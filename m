From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild build-vm-with-bootloader` size + hang regression
Date: Tue, 27 Jun 2023 09:55:42 +0000
Message-ID: <240086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240086
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos-rebuild build-vm-with-bootloader` regressed in nixos-23.05 (compared to nixos-22.11) in that it now creates a disk image containing the full system closure, whereas before it used the host Nix store (at least for /nix/store, there was a small separate disk image for the bootloader).

The result is that big system closures now requires equally big /tmp for building the VM. And if your closure size is >= 64 GiB, then the build hangs and cannot even be built: https://github.com/lkl/linux/issues/466

### Steps To Reproduce
Run `nix-build ./the-file-below.nix` in a nixpkgs tree checked out at nixos-23.05 (e.g. bb8b5735d6f7e06b9ddd27de115b0600c1ffbdb4):

```nix
# Reproducer for NixOS VM using *a lot* more space at build time in 23.05 than
# 22.11. Also observe hanging when the closure size is >= 64 GiB, due to
# https://github.com/lkl/linux/issues/466.
#
# The issue appears when nixpkgs decides to build a disk image for the VM,
# containing everyhing. In nixos-22.11 it didn't need to do that, instead it
# used everything from the host Nix store, except a small boot disk for the
# bootloader.
#
# If it starts building "nixos-boot-disk", thats good/fine, but building
# "nixos-disk-image" is bad.

{ nixpkgs ? ./. }:

let
  nixosFunc = import (nixpkgs + "/nixos/default.nix");

  mkClosureSizeGiB =  sizeGiB: id: pkgs:
    pkgs.runCommand "closure-size-${toString sizeGiB}-GiB-id-${toString id}"
    { nativeBuildInputs = with pkgs; [ util-linux ]; }
    ''
      mkdir -p "$out"
      fallocate -l "${toString sizeGiB}"GiB "$out/bigfile"
    '';

  # Closures above 64 GiB hang: https://github.com/lkl/linux/issues/466
  vmClosureSizeGiB = 66;

  configuration = { config, lib, pkgs, ... }:
  {
    environment.systemPackages =
      builtins.map (id: mkClosureSizeGiB 1 id pkgs) (lib.range 1 vmClosureSizeGiB);
  };
in
  (nixosFunc { inherit configuration; }).vmWithBootLoader
```

Beware that it creates 66 GiB of files in the Nix store, and then 66 GiB extra in /tmp at build time.

### Expected behavior
I expect the vm-with-bootloader configuration to use the host Nix store for everything but the bootloader partition (which is typically much smaller than the closure size), like it did in NixOS 22.11.

### Additional context
I ran git bisect and found:

```
  There are only 'skip'ped commits left to test.
  The first bad commit could be any of:
  58f4c3944db804bd28d35ceb4687961683052a91
  76c7b656bfa9b20a4172f7901285560db4c2c695
  e3a41f3fec8ddfc9e20df2e10f49c464525defa3
  614b83a3285ca44650473e73f9777d7c41fe88a1
  We cannot bisect more!
```

Of them, I think 76c7b656bfa9b20a4172f7901285560db4c2c695 ("nixos/qemu-vm: refactor bootDisk generation using make-disk-image") looks the most relevant. CC @RaitoBezarius.

Additional observations:

* The description of virtualisation.useNixStoreImage indicates that the default setting is to use the host Nix store through 9p, precisely due to the build time size requirement of creating a disk image. But still the image is made.
* virtualisation.mountHostNixStore seems to be set to `false` in the useBootLoader case, but even if that option is set to `true` it looks like the Nix code still creates the disk image.
* Due to some non-reproducible packages in nixpkgs, building the disk image of a closure is error prone (compared to sharing host Nix store): https://discourse.nixos.org/t/error-hash-mismatch-importing-path/26353/4


### Notify maintainers
(No maintainers found for nixos/modules/virtualisation/qemu-vm.nix.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240086
