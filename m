From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd v254: `/sysroot` present after boot
Date: Fri, 29 Sep 2023 12:03:49 +0000
Message-ID: <258022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258022
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When booting with systemd v254, `/sysroot` is present after boot, containing a single directory that was supposed to be mounted from another device (root is a tmpfs, with persistent stuff mounted in). The contents are copied in, so they are duplicated in `/sysroot`.
Since root is a tmpfs, this directory is definitely being created during boot.

It also seems that `/var/lib` and `/var/log` are mounted in initrd before the device that they are supposed to be mounted from is unlocked, so there might be something going wrong with regards to the dependencies.

Full boot log here: https://gist.github.com/R-VdP/a30d3e4ae39772fcfe6f503ba5128fcc
System config here: https://git.sr.ht/~r-vdp/nixos-config/tree/b05e0ac8369067d10225e668f79c2de8cd7d6317/item/hosts/starbook/default.nix (booted in the `root-on-tmpfs` specialisation defined in that file).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot with systemd 254 (I will try to come up with a minimal reproducer when I find the time)
2. Notice that `/sysroot` exists

### Expected behavior
* No `/sysroot`
* Filesystems in initrd mounted in the right order

### Notify maintainers
@ElvishJerricco

### Metadata
```console
➜ nix run 'nixpkgs#nix-info' -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230927.8a86b98.20230929.2dfec04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.0`
 - nixpkgs: `/etc/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258022
