From: "alan-strohm" <alan-strohm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proxmox-image fails to build with qemu 7.0
Date: Sat, 07 May 2022 18:44:48 +0000
Message-ID: <171989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171989
X-GitHub-Login: alan-strohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After qemu: 6.2.0 -> 7.0.0 (commit 9d733f3d4975fb3c516a2bf2bf1bc6f50781a553) proxmox-image fails to build.

### Steps To Reproduce
Steps to reproduce the behavior:
`nix run github:nix-community/nixos-generators -- -f proxmox -I nixpkgs=https://releases.nixos.org/nixos/unstable/nixos-22.05pre375061.c777cdf5c56/nixexprs.tar.xz`

### Expected behavior
Command should produce a vma image

### Actual behavior
Various compilation errors (copied in case others are searching for a fix)
FAILED: libblock.fa.p/vma-writer.c.o
 ../vma-writer.c:206:5: error: too few arguments to function 'aio_set_fd_handler'
../vma-writer.c:209:5: error: too few arguments to function 'aio_set_fd_handler'

### Additional context
We probably need a rebased patch from proxmox:
https://git.proxmox.com/?p=pve-qemu.git;a=history;f=debian/patches/pve/0026-PVE-Backup-add-vma-backup-format-code.patch;h=b37b17c286da3d32945fbee8ee4fd97a418a50db;hb=HEAD

### Notify maintainers
@illustris @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171989
