From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-stage-1: Default to full systemd build.
Date: Wed, 04 Oct 2023 04:16:12 +0000
Message-ID: <258920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258920
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

By building systemd stage 1 with the full systemd build, we get to remove a couple of systemd build variants, and we can stop juggling `boot.initrd.systemd.package` definitions depending on what features an initrd feature depends on. Plus it's nice for the full feature set of systemd to be available by default for users who want to take advantage of them.

The drawback is that initrd increases in size marginally. I've written a nix expression that builds a few different variants of initrd to compare their sizes: https://gist.github.com/ElvishJerricco/ca36d26fd30b78b211aea10604b9885e

Here are the results:
```
11M	initrd
12M	initrd-cryptsetup-luks
12M	initrd-network
13M	initrd-network-cryptsetup-luks
8.8M	initrd-systemd
12M	initrd-systemd-cryptsetup
14M	initrd-systemd-cryptsetup-luks
17M	initrd-systemd-cryptsetup-luks-tpm2
15M	initrd-systemd-cryptsetup-tpm2
14M	initrd-systemd-full-cryptsetup
15M	initrd-systemd-full-cryptsetup-luks
18M	initrd-systemd-full-cryptsetup-luks-tpm2
16M	initrd-systemd-full-cryptsetup-tpm2
16M	initrd-systemd-full-network-cryptsetup
17M	initrd-systemd-full-network-cryptsetup-luks
19M	initrd-systemd-full-network-cryptsetup-luks-tpm2
18M	initrd-systemd-full-network-cryptsetup-tpm2
14M	initrd-systemd-network
15M	initrd-systemd-network-cryptsetup
16M	initrd-systemd-network-cryptsetup-luks
18M	initrd-systemd-network-cryptsetup-luks-tpm2
17M	initrd-systemd-network-cryptsetup-tpm2
```
The increase in size for using the full build is marginal, with the notable exception that disabling `withCryptsetup` significantly reduces the size (but we don't even do this for `systemdStage1` right now).

## Things done

I've run all the nixos tests for systemd stage 1. The only failures were ones that are already failing on master (namely: `hibernate-systemd-stage-1`, `installer-systemd-stage-1.simpleSpecialised`, and `installer-systemd-stage-1.simpleUefiGrubSpecialisation`).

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258920
base-commit: 8921c70ce0c66f5f6719a591a5cddc4bd3b2635c
