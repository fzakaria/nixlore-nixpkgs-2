From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5: use 5.15 LTS for certain packages
Date: Sun, 24 Apr 2022 07:25:10 +0000
Message-ID: <170061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170061
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Use qt5.15 LTS instead of qt5.14 for packages currently not building due to broken qtwebengine 5.14
(see https://github.com/NixOS/nixpkgs/issues/169996)

packages were checked on hydra and if broken, tried to build with qt 5.15. If this succeeded, they were upgraded here.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

This is a semi-automatic executed nixpkgs-review with nixpkgs-review-checks extension. It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of nixpkgs-review run on x86_64-linux 1

3 packages failed to build and already failed to build on hydra master:

- linuxKernel.packages.linux_4_14_hardened.virtualbox: log was empty
- linuxKernel.packages.linux_4_19_hardened.virtualbox: log was empty
- linuxKernel.packages.linux_5_4_hardened.virtualbox: log was empty

1 package failed to build and are new build failure:

- colmapWithCuda: log was empty

29 packages built:

- colmap
- digitalbitbox
- golden-cheetah
- librecad
- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_16.virtualbox
- linuxKernel.packages.linux_5_17.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox
- linuxKernel.packages.linux_zen.virtualbox
- mendeley
- nixnote2
- nmapsi4
- qlandkartegt
- virtualbox
- virtualboxHardened
- virtualboxWithExtpack
- wpsoffice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170061
base-commit: c3a0ba0b11cf397ddb9563b64e05776664ba6a41
