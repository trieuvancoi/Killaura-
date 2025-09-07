-- === Fly + Kill Aura Script cho Roblox Private Server ===
-- Lưu ý: chỉ dùng trong game riêng của bạn, tránh bị ban

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- === Fly (Bay) ===
local flying = false
local flySpeed = 50

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.F then
        flying = not flying
    end
end)

RunService.RenderStepped:Connect(function(delta)
    if flying then
        local moveDir = Vector3.new()
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + workspace.CurrentCamera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - workspace.CurrentCamera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - workspace.CurrentCamera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + workspace.CurrentCamera.CFrame.RightVector end

        if moveDir.Magnitude > 0 then
            hrp.CFrame = hrp.CFrame + moveDir.Unit * flySpeed * delta
        end
    end
end)

-- === Kill Aura (Tự đánh NPC) ===
local radius = 10 -- Bán kính tấn công

RunService.Heartbeat:Connect(function()
    for _, npc in pairs(workspace.NPCs:GetChildren()) do
        if npc:FindFirstChild("Humanoid") and npc:FindFirstChild("HumanoidRootPart") then
            local distance = (npc.HumanoidRootPart.Position - hrp.Position).Magnitude
            if distance <= radius then
                npc.Humanoid.Health = npc.Humanoid.Health - 10
            end
        end
    end
end)

print("Fly + Kill Aura script đã chạy!")
