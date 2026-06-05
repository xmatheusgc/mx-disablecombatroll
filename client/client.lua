Citizen.CreateThread(function()
    while true do
        local sleep = 500
        local ped = PlayerPedId()

        -- Only run high-frequency logic if armed
        if IsPedArmed(ped, 6) then 
            sleep = 0

            -- Robust Aiming detection (Free aiming, holding Aim button 25, or engine-level Aiming Flag 78)
            local isAiming = IsPlayerFreeAiming(PlayerId()) or IsControlPressed(0, 25) or IsDisabledControlPressed(0, 25) or GetPedConfigFlag(ped, 78, true)

            -- Block Roll (INPUT_JUMP = 22) while aiming
            if isAiming then
                DisableControlAction(0, 22, true)
            end
        end

        Citizen.Wait(sleep)
    end
end)