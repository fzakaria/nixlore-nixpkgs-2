From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] klibc: 2.0.10 -> 2.0.11
Date: Fri, 02 Dec 2022 10:40:56 +0000
Message-ID: <204080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204080
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Changelog: https://lists.zytor.com/archives/klibc/2022-October/004689.html

Had to rebase the no-reinstall-kernel-headers.patch

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) - nixos/tests/initrd-network-ssh
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 204080` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.v86d
- linuxPackages_hardkernel_latest.v86d

  20 packages built:

- klibc
- klibcShrunk
- linuxKernel.packages.linux_4_14.v86d
- linuxPackages_4_14_hardened.v86d (linuxKernel.packages.linux_4_14_hardened.v86d)
- linuxKernel.packages.linux_4_19.v86d
- linuxPackages_4_19_hardened.v86d (linuxKernel.packages.linux_4_19_hardened.v86d)
- linuxKernel.packages.linux_5_10.v86d
- linuxPackages_5_10_hardened.v86d (linuxKernel.packages.linux_5_10_hardened.v86d)
- linuxPackages.v86d (linuxKernel.packages.linux_5_15.v86d)
- linuxPackages_hardened.v86d (linuxPackages_5_15_hardened.v86d)
- linuxKernel.packages.linux_5_4.v86d
- linuxPackages_latest.v86d (linuxKernel.packages.linux_6_0.v86d)
- linuxKernel.packages.linux_6_0_hardened.v86d
- linuxPackages_latest-libre.v86d (linuxKernel.packages.linux_latest_libre.v86d)
- linuxPackages-libre.v86d (linuxKernel.packages.linux_libre.v86d)
- linuxPackages_lqx.v86d (linuxKernel.packages.linux_lqx.v86d)
- linuxPackages_testing_bcachefs.v86d (linuxKernel.packages.linux_testing_bcachefs.v86d)
- linuxPackages_xanmod.v86d (linuxKernel.packages.linux_xanmod.v86d)
- linuxPackages_xanmod_latest.v86d (linuxKernel.packages.linux_xanmod_latest.v86d ,linuxPackages_xanmod_stable.v86d)
- linuxPackages_zen.v86d (linuxKernel.packages.linux_zen.v86d)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204080
base-commit: 132e60b840e1a51ec93484a175cd1cb2adaf8e30
