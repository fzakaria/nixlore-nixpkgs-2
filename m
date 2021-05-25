From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel NULL pointer dereference with 5.11.21+
Date: Tue, 25 May 2021 17:30:55 +0000
Message-ID: <124403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124403
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Recently rebooted my laptop (Dell XPS 13 9310) with 5.11.21 kernel, and it seems to stuck on boot. Booting with 5.11.20 kernel shows following error for the failing boot on journalctl logs: [error.txt](https://github.com/NixOS/nixpkgs/files/6541249/error.txt)

**To Reproduce**
Steps to reproduce the behavior:
1. Use `kernelPackages = pkgs.linuxPackages_latest;` with XPS 9310
2. Boot into new generation

**Additional context**
It's 100% reproducible on my laptop. No other kernel versions had any stability issues. I can run more diagnostics if needed.
cmdline of working system, if related: `initrd=\efi\nixos\jqhv4s486wzamr02frfk2rwpprqv70sh-initrd-linux-5.11.20-initrd.efi systemConfig=/nix/store/g1haws7c408v0xiamni8s8pxm9siynal-nixos-system-innodellix-20.09.4132.52090c613ad init=/nix/store/g1haws7c408v0xiamni8s8pxm9siynal-nixos-system-innodellix-20.09.4132.52090c613ad/init intel_pstate=disable i915.enable_fbc=1 i915.enable_guc=2 i915.modeset=1 video=eDP-1:1920x1200@60 loglevel=4`

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.20, NixOS, 20.09.4132.52090c613ad (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4154.33824cdf8e4"`
 - channels(gurkan): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124403
