From: "kk-boop" <kk-boop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Filesystems type exfat pull in the FUSE driver regardless of native support
Date: Fri, 20 Nov 2020 23:20:07 +0000
Message-ID: <104430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104430
X-GitHub-Login: kk-boop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On kernels newer than 5.8 exfat is natively supported by the kernel. However, if `fileSystems."/mnt".type = "exfat";` is used, nix will pull in exfat package and will use the fuse driver. This can be bypassed by not using the type and mounting by hand (there is no link for `mount.exfat`, but `mount -t exfat` works still).

**To Reproduce**
Steps to reproduce the behavior:
1. Have an exfat volume
2. Add it to the `fileSystems` attribute, e.g.
```
  fileSystems."/exfat" = {
    device = "/dev/disk/by-label/exfat";
    fsType = "exfat";
  };
```
3. Confirm that filesystem type is `fuseblk` using `mount`.

**Expected behavior**
Using native kernel module for mounting exfat filesystems when kernel version is newer than 5.8.

**Additional context**
A check alike this already exists for the package `exfat-nofuse` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/exfat/default.nix#L11)
It seems that the check in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/exfat.nix could be responsible for this.

**Notify maintainers**
@makefu 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.8, NixOS, 21.03pre252388.069f183f16c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre252388.069f183f16c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104430
