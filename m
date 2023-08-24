From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenRGB systemd service conflicts with user-level configurations
Date: Thu, 24 Aug 2023 20:40:45 +0000
Message-ID: <251220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251220
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The systemd service that is created when installing the package results in conflicts with the user-level instance of OpenRGB, notably when adding additional lights results in the system service not loading in those devices and thus, not taking any changes that the user instance of OpenRGB makes. In my case in particular, I was trying to add my LED lights that are being controlled by WLED (which supports the E1.31 protocol). What I did to get it working was running OpenRGB in sudo and adding the devices there and then restarting the systemd service.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and run OpenRGB as a user
2. Add a new device such as a E1.31 device
3. Hit the rescan hardware, notice that none of the devices that were added (except for those built onto the computer) appear in the devices list.

### Expected behavior
Any changes that I make to the user level of OpenRGB should be updated onto the systemd service side, so that it can properly detect new E1.31 devices.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context/Possible Solution
One suggestion I think would fix this issue in particular is adding a configuration option for `hardware.openrgb` that allows the user to directly add in the devices, notably in this case, devices that use the E1.31 protocol (like WLED). Or if that doesn't work, maybe a system-link of the system-wide configurations to the relevant user configuration path.

### Notify maintainers
@jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.11 (Tapir), 23.11.20230813.100a155`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/h6vj301ddz8gfs48qlw4k2zcif40dssi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251220
