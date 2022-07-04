From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: update patch linux-5.18 -> linux-5.19
Date: Mon, 04 Jul 2022 20:22:13 +0000
Message-ID: <180165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180165
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This fixes https://github.com/NixOS/nixpkgs/issues/179210 , also possibly https://github.com/NixOS/nixpkgs/issues/177911 .

Short Background (more details are in the former issue given above as well as in the commit message):

https://github.com/NixOS/nixpkgs/pull/175507 updated VirtualBox to 6.1.34 and also added a patch, published in the VirtualBox bug tracker, that fixes compatibility with linux 5.18: Meanwhile, at least one of the kernel commits that caused the incompatibility got backported to LTS kernel branches.  The patch, however, does not address those changes on earlier kernel versions.

Hence VirtualBox no longer works properly with LTS kernel branches, including the 5.15 branch which is used by default on NixOS unstable (and NixOS 22.05).  This is particularly unfortunate as the bug can cause silent data corruption on the guest's filesystems, which can only be detected by a checksumming file system, or simply by random malfunctions in the guest.

The VirtualBox developers also posted an updated version of the patch, which expands its logic to LTS versions of the kernel.  The pull request at hand replaces the "old" patch with the "new" one, thereby fixing VirtualBox if used with LTS kernels 5.10 or 5.15.

Notifying maintainer: @svanderburg

Notifying author of update to VirtualBox 6.1.34: @alyssais

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [x] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [ ] and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - [x] or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - [ ] made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`): *only VirtualBox itself*
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- linuxKernel.packages.linux_testing_bcachefs.virtualbox

  23 packages built:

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
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox
- linuxKernel.packages.linux_zen.virtualbox
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180165
base-commit: 95cc37ab9a2b9d402a2f6df83d520e7dd19c5f4d
