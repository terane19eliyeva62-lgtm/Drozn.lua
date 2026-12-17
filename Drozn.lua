--=====================================================
--  Legends Battlegrounds — Fake Dash / Spin Script
--  Düymə adı: Droznn1  (ekranda görünən düymə)
--=====================================================
local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")

local LP = Players.LocalPlayer

-- ===== AYARLAR =====
local SPIN_SPEED  = 90      -- fırlanma sürəti (dərəcə/frame). 60-120 arası yaxşıdır
local DASH_POWER  = 6       -- yerində sürüşmə gücü (0 = yerində fırlanır)
local BUTTON_TEXT = "Droznn1"
local SPIN_TIME   = 0.6     -- düyməyə basanda neçə saniyə fırlansın

-- ===== VƏZİYYƏT =====
local spinning   = false
local spinTimer  = 0

local function getHRP()
    local char = LP.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

-- ===== EKRAN DÜYMƏSİ =====
local sg = Instance.new("ScreenGui")
sg.Name = "Droznn1Gui"
sg.ResetOnSpawn = false
sg.Parent = LP:WaitForChild("PlayerGui")

local btn = Instance.new("TextButton")
btn.Name = BUTTON_TEXT
btn.Size = UDim2.new(0, 110, 0, 110)
btn.Position = UDim2.new(0, 20, 0.5, -55)
btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
btn.BackgroundTransparency = 0.2
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Text = BUTTON_TEXT
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.AutoButtonColor = true
btn.Parent = sg

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = btn

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 200, 0)
stroke.Thickness = 2
stroke.Parent = btn

-- ===== DÜYMƏYƏ BASMA =====
btn.MouseButton1Click:Connect(function()
    spinning = true
    spinTimer = SPIN_TIME
end)

-- ===== FIRLANMA / DASH =====
RunService.Heartbeat:Connect(function(dt)
    if not spinning then return end

    spinTimer = spinTimer - dt
    if spinTimer <= 0 then
        spinning = false
        return
    end

    local hrp = getHRP()
    if not hrp then return end

    local cf = hrp.CFrame

    -- 1) Sürətli fırlanma
    hrp.CFrame = cf * CFrame.Angles(0, math.rad(SPIN_SPEED), 0)

    -- 2) Yerində "dash" sürüşməsi
    if DASH_POWER > 0 then
        local look = cf.LookVector
        hrp.AssemblyLinearVelocity = Vector3.new(
            look.X * DASH_POWER,
            hrp.AssemblyLinearVelocity.Y,
            look.Z * DASH_POWER
        )
    end
end)
