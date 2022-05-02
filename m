From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: display-manager race condition
Date: Mon, 02 May 2022 16:16:17 +0000
Message-ID: <171281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171281
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Sometimes `display-manager` fails to start at boot and drops to a tty. A `systemctl restart display-manager` fixes it, suggesting a race condition between initialisation of the X server and the graphics devices.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot machine
2. Be unlucky
3. Observe display-manager not starting

### Expected behavior

`display-manager` (SDDM in my case) to start at boot.

### Additional context

My system is a Dell XPS 9510, the graphics devices are:
```
00:02.0 VGA compatible controller: Intel Corporation TigerLake-H GT1 [UHD Graphics] (rev 01)
01:00.0 3D controller: NVIDIA Corporation GA107M [GeForce RTX 3050 Ti Mobile] (rev a1)
```
The relevant lines from my configuration:
```
  services.xserver.enable = true;
  services.xserver.layout = "us";

  services.xserver.libinput.enable = true;

  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = enablePlasma5;
  services.xserver.desktopManager.plasma5.runUsingSystemd = true;
  services.xserver.videoDrivers        = [ "modesetting" "nvidia" "displaylink" ];
  services.xserver.dpi                 = 192;

  hardware.nvidia.prime.offload.enable = true;
  hardware.nvidia.prime.nvidiaBusId    = "PCI:1:0:0";
  hardware.nvidia.prime.intelBusId     = "PCI:0:2:0";
  hardware.nvidia.powerManagement.enable = true;
  hardware.nvidia.powerManagement.finegrained = true;
```
#### Logs

Unsuccessful start: [dmbad.txt](https://github.com/NixOS/nixpkgs/files/8604227/dmbad.txt)

Successful start: [dmgood.txt](https://github.com/NixOS/nixpkgs/files/8604228/dmgood.txt)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.20, NixOS, 22.05 (Quokka), 22.05.20220426.e10da1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171281
