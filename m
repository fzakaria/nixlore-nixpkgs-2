From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/mtp: init
Date: Mon, 15 Nov 2021 06:24:44 +0000
Message-ID: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds a fully fledged NixOS VM integration test which uses jmtpfs and gvfs to test the functionality of MTP inside of NixOS. It uses USB device emulation in QEMU to create MTP device(s) which can be tested against.

This was motivated by https://github.com/NixOS/nixpkgs/issues/145824, since MTP broke and my friend was unable to interact with his Android Phone in NixOS, seemingly due to the libmtp 1.1.19 upgrade.

This NixOS test proves that upgrading to libmtp 1.1.19 is not the cause of the regression, as the test will fail on 7b06961 (the commit that introduced 1.1.19), and also fail on 946ea034cdd7d948119486f1f7726b4c8a937a88 (the commit prior to the upgrade to 1.1.19)

I have prepared three branches so that viewers of this PR can test for themselves:

##### Running this test on `nixos-21.05` (working)
`nix build github:matthewcroughan/nixpkgs/basedOn21.05#nixosTests.mtp -L`
##### Before the update to libmtp-1.1.19 (broken)
`nix build github:matthewcroughan/nixpkgs/before-libmtp-1.1.19#nixosTests.mtp -L`
##### After the update to libmtp-1.1.19 (broken)
`nix build github:matthewcroughan/nixpkgs/after-libmtp-1.1.19#nixosTests.mtp -L`

Co-authored-by: nixinator <33lockdown33@protonmail.com>

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146084
base-commit: 33d85a8e2468f7bbda6ec86b01429cab67559360
