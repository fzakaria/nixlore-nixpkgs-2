From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia: driver/library version mismatch
Date: Wed, 22 Sep 2021 13:12:09 +0000
Message-ID: <138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138943
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I have collision between two different versions of nvidia-x11 derivation:
```
>:/ nvidia-smi 
Failed to initialize NVML: Driver/library version mismatch
>:/ file `which nvidia-smi`
/nix/var/nix/profiles/default/bin/nvidia-smi: symbolic link to /nix/store/q3g0bx2603v01n1sbnva321p48v2hdnp-nvidia-x11-460.73.01-5.11.21-bin/bin/nvidia-smi

>:/ modinfo nvidia | grep filename
filename:       /run/current-system/kernel-modules/lib/modules/5.13.18/misc/nvidia.ko
>:/ file /run/current-system/kernel-modules/lib/modules/5.13.18/misc/nvidia.ko
/run/current-system/kernel-modules/lib/modules/5.13.18/misc/nvidia.ko: symbolic link to /nix/store/pkqf89ah7vih1i8v09z883ck8972n9j1-nvidia-x11-470.57.02-5.13.18-bin/lib/modules/5.13.18/misc/nvidia.ko
```

Kernel module is from nvidia-x11-470.57.02-5.13.18 but nvidia-smi is symlinked from nvidia-x11-460.73.01-5.11.21
My config:
```
extraModulePackages = [ pkgs.linuxPackages_5_13.nvidia_x11 ];
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia.package = pkgs.linuxPackages_5_13.nvidia_x11;
```

How can I debug this problem?

```
>:/ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev
copying path '/nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.18, NixOS, 21.05.3294.3397f0ede9e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3294.3397f0ede9e, home-manager-20.09, nixos-hardware, nixos-unstable-21.11pre316684.79c444b5bde"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138943
