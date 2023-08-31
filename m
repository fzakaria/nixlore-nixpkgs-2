From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM not loading /etc/sddm.conf
Date: Thu, 31 Aug 2023 13:45:21 +0000
Message-ID: <252577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252577
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

SDDM is not using the configuration file that the NixOS module has prepared for it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. My setup using NixOS 23.05
```nix
  services.xserver.enable = true;
  services.xserver.displayManager.sddm = {
    enable = true;
    settings = {
      General.DisplayServer = "wayland";
    };
  };
  programs.xwayland.enable = true;
  programs.sway.enable = true;
```
2. `$ grep DisplayServer /etc/sddm.conf` outputs `DisplayServer=wayland` as expected
3. `sytemctl status display-manager.service` shows `xorg-server` running, also includes a log line that says `sddm[23833]: Loading theme configuration from ""`

### Expected behavior

I expected it to use wayland as prescribed.

### Additional context

I tried switching from lightdm to a wayland display manager, as having xserver running claims my GPUs which then Oops the kernel when I try to use VFIO passthrough on them. VFIO and device rebinding seems to work fine with wayland, so I need to use a display manager running on it as opposed to X.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.05 (Stoat), 23.05.20230829.2ab91c8`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"home-manager, nixos"`
 - channels(kuba): `"home-manager, nixpkgs"`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252577
