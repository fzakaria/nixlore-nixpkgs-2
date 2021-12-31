From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dmd: made derivation compile when overriding to certain older versions
Date: Fri, 31 Dec 2021 19:26:12 +0000
Message-ID: <152988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152988
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ported legacy compatibility improvements from [oldDDerivations](https://github.com/dukc/oldDDerivations). These let dmd to build if the user overrides version/hashes to DMD version 2.084.1, 2.087.1 or 2.088.1, and likely some other versions of around that age.

Also added myself as DMD maintainer - if you do not want me, tell and I remove myself again.

###### Motivation for this change

@lionello [mentioned earlier](https://github.com/NixOS/nixpkgs/pull/127932#discussion_r694052350) he wants to make it easy for the user to override the versions/hashes as needed.

###### Things done

I have already tested the derivation on oldDDerivations, using it with the official channels. I also test-built this PR with DMD version 2.084.1. You can test yourself with `nix-build -E 'with import ./default.nix {}; dmd.override {version = "...";dmdSha256 = "...";druntimeSha256 = "...";phobosSha256 = "...";}'` at root directory - the quickest way to get the versions/hashes is oldDDerivations.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152988
base-commit: ad532c1d80c5a78804894a5db3fcca5dfd1d5851
