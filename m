From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg fails to start in newer NixOS (>= 21.05) on a machine with a broken display and an external screen
Date: Mon, 30 Aug 2021 04:00:03 +0000
Message-ID: <136138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136138
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On a laptop with a busted screen (working from an external monitor), NixOS 20.09 and 20.03 (tested) will boot normally,
yet on 21.05 (tested) ```display-manager.service``` will fail, leaving you to start on tty1. The system is otherwise operational.

The NixOS 21.05 live USB works (tested), however, the installed system doesn't.

Other things that were tried:

1) ```hardware.enableRedistributableFirmware = true;``` (didn't work)
2)  ```
     imports = [
      <nixpkgs/nixos/modules/profiles/all-hardware.nix>
    ];

(enabling all hardware. Didn't work either. Didn't know about ```hardware.enableAllFirmware```, so not tried)

3) ```
    services.xserver.videoDrivers = [
      "radeon"
      "cirrus"
      "vesa"
      "modesetting"
    ]

(setting the old drivers as this is one of the major changes from 20.09 to 21.05 related to ```services.xserver```. didn't work.)

Things that weren't tried:

1) ```hardware.enableAllFirmware = true;```
2) using Wayland

### Steps To Reproduce
This can be hard to reproduce. Could be done on a virtual machine (?) or physically by booting on a laptop with its own screen disconnected.

### Expected behavior
Graphical shell as normally expected. This could be important in emergency situations with bad hardware.

### Additional context
More info:

[Xorg logs, 21.05](https://pastebin.com/GGSQ8khF)
[Xorg logs, 20.09](https://pastebin.com/ABpsVRHx)
[Xorg logs, 21.05 with 20.09 video drivers](https://pastebin.com/uhx6ffNH)
[Some extra info](https://pastebin.com/79qG9hGa)

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122, NixOS, 20.09.4393.068984c00e0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4393.068984c00e0"`
 - channels(chava): `"newNix, nixos, oldNix"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.xserver
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136138
