From: "tommy4st" <tommy4st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for F2FS compression in kernel is missing
Date: Fri, 22 Jan 2021 20:10:17 +0000
Message-ID: <110534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110534
X-GitHub-Login: tommy4st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Even so the f2fs-tools support enabling compression, the kernel doesn't right now. 

**To Reproduce**
Steps to reproduce the behavior:
1. Create a f2fs filesystem with `mkfs.f2fs -O extra_attr,compression /dev/sda1`
2. Mount it: `mount -o compress_algorithm=lz4 /dev/sda1 /mnt`
3. Enable compression for all files and folders there: `chattr -R +c /mnt`
4. Create new file: `touch /mnt/wontwork`
5. Try to read it: `cat /mnt/wontwork`
6. Result: "Operation not supported"

**Expected behavior**
The file should be readable.

**Additional context**
ArchLinux and Debian both use the following kernel config:
```
CONFIG_F2FS_FS=m
CONFIG_F2FS_STAT_FS=y
CONFIG_F2FS_FS_XATTR=y
CONFIG_F2FS_FS_POSIX_ACL=y
CONFIG_F2FS_FS_SECURITY=y
CONFIG_F2FS_FS_COMPRESSION=y
CONFIG_F2FS_FS_LZO=y
CONFIG_F2FS_FS_LZ4=y
CONFIG_F2FS_FS_ZSTD=y
CONFIG_F2FS_FS_LZORLE=y
```
F2FS compression is available since 5.6.

**Notify maintainers**
@Atemu ?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.6-zen1, NixOS, 21.03pre265130.f217c0ea7c1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre265130.f217c0ea7c1, home-manager, nixos-hardware, nixpkgs-21.03pre264882.92c884dfd71"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110534
