From: "ThoFrank" <ThoFrank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia-X11 build fails on 22.05 with kernel 6.0
Date: Wed, 12 Oct 2022 10:11:34 +0000
Message-ID: <195654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195654
X-GitHub-Login: ThoFrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Choose channel 22.05
2. Install Nvidia drivers as explained in the [wiki](https://nixos.wiki/wiki/Nvidia)
3. Choose latest linux kernel `boot.kernelPackages = pkgs.linuxPackages_latest;`
4. Try to build `nixos-rebuild build`

### Build log
https://gist.github.com/ThoFrank/d69e5c3e58b13a9d05ae35438b7aef1e

### Additional context
[Pathing current drivers might work](https://forums.developer.nvidia.com/t/470xx-drivers-and-linux-6-0-kernel/229735)
[Newer driver versions could work](https://www.phoronix.com/news/NVIDIA-515.76-Linux-Driver)

### Notify maintainers

@jonringer

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.12, NixOS, 22.05 (Quokka), 22.05.3495.9ecc270f02b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, unstable"`
 - channels(thomasfrank): `"home-manager-21.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195654
