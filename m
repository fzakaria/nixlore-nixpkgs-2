From: "cakmakb" <cakmakb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia drivers fail to install
Date: Thu, 08 Dec 2022 10:05:22 +0000
Message-ID: <205125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205125
X-GitHub-Login: cakmakb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
- Add this into configuration.nix:
```console
nixpkgs.config.allowUnfree = true;
services.xserver.videoDrivers = [ "nvidia" ];
hardware.opengl.enable = true;
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.production;
```
- execute: sudo nixos-rebuild switch 

### Expected behavior
Successfull installation of nvidia drivers

### Build log
[Link](https://gist.github.com/cakmakb/cc5acbd09f9a6550eade9f9364c118a5)

### Hardware
- HP Zbook G6 17
- CPU: Intel Xeon e-2286m
- GPU: Nvidia Quadro RTX 5000

### Additional context
- Tested with hybrid graphics on/off
- Tested with Kernels 4.19, 5.15, 6.0
- Nvidia drivers 515-520 worked before on Pop_Os!/EndeavourOS on Kernels 5.1x, 5.19, 6.0
- I tried stable, production, latest, beta, vulkan_beta and even legacy_470 without success. The examples here used production. 
- Tested different USB drives and even a DVD as installation media.
- Booted into a live session from the install media, inserted the lines above into configuration.nix and tried to rebuild. On an older Laptop with a Nvidia card the driver is installed successfully, but not on this machine.
- If I boot with kernel parameter "acpi=off" the installation is successful!
- After installation with acpi=off and removal of the kernel parameter the nvidia driver is in a working condition

### Metadata
```console
[cakmakb@hpZbook17:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.691.5528350186a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(cakmakb): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205125
