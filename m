From: "alvatar" <alvatar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs package fails to generate a module and provide zfs filesystem support
Date: Sun, 25 Apr 2021 10:28:38 +0000
Message-ID: <120585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120585
X-GitHub-Login: alvatar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**zfs package fails to generate a module and provide zfs filesystem support (not NixOS on ZFS, just support for reading ZFS filesystems)**
My intention is to just be able to mount a zfs external drive, not to run NixOS on ZFS as described [here](https://nixos.wiki/wiki/NixOS_on_ZFS).

**To Reproduce**
Steps to reproduce the behavior:
1. Add "zfs", or "zfsStable" or "zfsUnstable" to configuration.nix

**Expected behavior**
 `zpool create -f mydrive /dev/sda` or  `zfs create poolname/name` should work. Instead, they say that zfs kernel module is not loaded and suggest loading it. After running `modprobe zfs`, I get this error:
`modprobe: FATAL: Module zfs not found in directory /run/current-system/kernel-modules/lib/modules/5.4.111`


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.111, NixOS, 20.09.3888.4263ba5e133 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3888.4263ba5e133, nixos-hardware"`
 - channels(alvatar): `"nixos-20.09.1500.edb26126d98"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120585
