From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wolfssl: 5.4.0 -> 5.5.0
Date: Sat, 17 Sep 2022 09:09:29 +0000
Message-ID: <191628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191628
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/wolfSSL/wolfssl/releases/tag/v5.5.0-stable
Fixes CVE-2022-38152.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- aqemu
- linuxKernel.packages.linux_testing_bcachefs.virtualbox

  1 package failed to build:

- ocamlPackages.ocaml-freestanding

  54 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- colima
- cot (python310Packages.cot)
- diffoscope
- gnome.gnome-boxes
- libguestfs
- libguestfs-with-appliance
- lima
- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14_hardened.virtualbox
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_18.virtualbox
- linuxKernel.packages.linux_5_18_hardened.virtualbox
- linuxKernel.packages.linux_5_19.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox
- linuxKernel.packages.linux_xanmod_tt.virtualbox
- linuxKernel.packages.linux_zen.virtualbox
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python310Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_test
- qtemu
- quickemu
- rpcs3
- simh
- solo5
- vagrant
- vde2
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- wolfssl
- zpool-auto-expand-partitions

`ocamlPackages.ocaml-freestanding` appears to be already broken on `master`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191628
base-commit: 19e00d10fd37016fc1376b862b69a3422bc50efc
