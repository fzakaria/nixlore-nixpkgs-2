From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant service fails to restart on i686
Date: Mon, 25 Jan 2021 04:35:31 +0000
Message-ID: <110736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110736
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Upon running `nixos-rebuild switch` in a system configuration with `networking.wireless.enable = true;`, wpa_supplicant fails to restart.

**To Reproduce**
```
[hamza@Studio-1555-NixOS:~]$ sudo nixos-rebuild switch 
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/kygpdlmwm9z2x1sd9shqfvib8zkp7xs3-system-path.drv
  /nix/store/i2q0g4i4ybs37bxpddnwggcpj6q0ni9a-dbus-1.drv
  /nix/store/ha6xrqfyp3qnp34cv7y0y3gijirpp9xq-unit-dbus.service.drv
  /nix/store/g2fqyys95pa16cb05vdyn4amcdpgv89y-user-units.drv
  /nix/store/cr3waai5j1f14qfd9b680w85dxrc0l9d-unit-polkit.service.drv
  /nix/store/g9znlnzkpgakg7kjqj0vx4dfgby9jlpi-unit-dbus.service.drv
  /nix/store/qm34y2ladyx9lh03xr44q4fskas7jm0l-unit-systemd-fsck-.service.drv
  /nix/store/syvf1ymb7w15khn3jacskyclvynbxcv4-unit-accounts-daemon.service.drv
  /nix/store/qzang2b3l5jm20gpykk5j67zdbbwgdh9-system-units.drv
  /nix/store/4ax3c4kpwm7q0g3q4val0h7vw4dzhqya-etc.drv
  /nix/store/bkka07wq5cphkdvwqwn2fwnj9cilwffv-nixos-system-Studio-1555-NixOS-20.09.2660.da3378c4aaf.drv
building '/nix/store/kygpdlmwm9z2x1sd9shqfvib8zkp7xs3-system-path.drv'...
created 7494 symlinks in user environment
gtk-update-icon-cache: Cache file created successfully.
building '/nix/store/i2q0g4i4ybs37bxpddnwggcpj6q0ni9a-dbus-1.drv'...
building '/nix/store/syvf1ymb7w15khn3jacskyclvynbxcv4-unit-accounts-daemon.service.drv'...
building '/nix/store/cr3waai5j1f14qfd9b680w85dxrc0l9d-unit-polkit.service.drv'...
building '/nix/store/qm34y2ladyx9lh03xr44q4fskas7jm0l-unit-systemd-fsck-.service.drv'...
building '/nix/store/g9znlnzkpgakg7kjqj0vx4dfgby9jlpi-unit-dbus.service.drv'...
building '/nix/store/ha6xrqfyp3qnp34cv7y0y3gijirpp9xq-unit-dbus.service.drv'...
building '/nix/store/qzang2b3l5jm20gpykk5j67zdbbwgdh9-system-units.drv'...
building '/nix/store/g2fqyys95pa16cb05vdyn4amcdpgv89y-user-units.drv'...
building '/nix/store/4ax3c4kpwm7q0g3q4val0h7vw4dzhqya-etc.drv'...
building '/nix/store/bkka07wq5cphkdvwqwn2fwnj9cilwffv-nixos-system-Studio-1555-NixOS-20.09.2660.da3378c4aaf.drv'...
updating GRUB 2 menu...
stopping the following units: accounts-daemon.service
activating the configuration...
setting up /etc...
reloading user units for hamza...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service
warning: the following units failed: wpa_supplicant.service

● wpa_supplicant.service - WPA Supplicant
     Loaded: loaded (/nix/store/9i1yvwsb1h6bmla5lghvdrmv87vdzjmf-unit-wpa_supplicant.service/wpa_supplicant.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Mon 2021-01-25 09:29:16 PKT; 90ms ago
    Process: 3062 ExecStart=/nix/store/9ck5ndxk2344b3v1n1f4vf4a15ain4ag-unit-script-wpa_supplicant-start/bin/wpa_supplicant-start (code=exited, status=255/EXCEPTION)
   Main PID: 3062 (code=exited, status=255/EXCEPTION)
         IP: 0B in, 0B out
        CPU: 14ms

Jan 25 09:29:16 Studio-1555-NixOS systemd[1]: Started WPA Supplicant.
Jan 25 09:29:16 Studio-1555-NixOS wpa_supplicant[3062]: Successfully initialized wpa_supplicant
Jan 25 09:29:16 Studio-1555-NixOS wpa_supplicant[3062]: Failed to open config file '/etc/wpa_supplicant.conf', error: No such file or directory
Jan 25 09:29:16 Studio-1555-NixOS wpa_supplicant[3062]: Failed to read or parse configuration '/etc/wpa_supplicant.conf'.
Jan 25 09:29:16 Studio-1555-NixOS systemd[1]: wpa_supplicant.service: Main process exited, code=exited, status=255/EXCEPTION
Jan 25 09:29:16 Studio-1555-NixOS systemd[1]: wpa_supplicant.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration

[hamza@Studio-1555-NixOS:~]$ 

```
**Expected behavior**
wpa_supplicant should restart

**Notify maintainers**
@globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110736
