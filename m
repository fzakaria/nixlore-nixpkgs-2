From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: missing libc in RPATH breaks executables in initramfs
Date: Sat, 31 Jul 2021 12:15:08 +0000
Message-ID: <132212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132212
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to copy executables that have libc-provided libraries in their `DT_NEEDED` to the initramfs, the script used to collect the libraries they depend on fails with `Couldn't satisfy dependency [library name]` because it cannot find those while searching the executable's `RUNPATH`. Some other executables normally in the initramfs DO have glibc in their `RUNPATH` (like busybox and lvm, which both pull in the library this first fails on (`libm.so.6`)), I am not sure why some do and some don't.
As a result, those executables are not usable as they fail to find all their libraries.

### Steps to reproduce
Add `boot.initrd.extraUtilsCommands = "copy_bin_and_libs ${pkgs.qemu-utils}/bin/qemu-nbd";` to the configuration.

## Related issues
#84043 is very loosely related? and contains some illuminating discussion about 'ldd' behavior in the absence of libc in `RUNPATH`.
#95808 tells tales of other cases of libc impurities (which I believe is what's happening here)

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.21, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.11pre304626.8ecc61c91a5, nixpkgs-21.11pre304626.8ecc61c91a5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132212
