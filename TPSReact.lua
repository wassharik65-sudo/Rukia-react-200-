-- TPS Street Soccer React Script
loadstring([[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

-- Trova la palla (nome tipico in TPS Street Soccer: "Ball")
local ball = workspace:WaitForChild("Ball")

-- Offset della palla rispetto al personaggio
local OFFSET = Vector3.new(0, 2, 2)

-- Aggiorna la posizione della palla ogni frame
RunService.RenderStepped:Connect(function()
    if ball and hrp then
        ball.CFrame = CFrame.new(hrp.Position + OFFSET)
    end
end)

-- Blocca altri giocatori dal rubare la palla
ball.Touched:Connect(function(hit)
    local hitPlayer = Players:GetPlayerFromCharacter(hit.Parent)
    if hitPlayer and hitPlayer ~= player then
        -- Riporta la palla vicino a te
        ball.CFrame = CFrame.new(hrp.Position + OFFSET)
    end
end)

print("TPSReact.lua attivo: la palla seguirà il tuo personaggio!")
]])()
