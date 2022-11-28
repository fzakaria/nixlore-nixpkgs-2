From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Mon, 28 Nov 2022 08:10:08 +0000
Message-ID: <203417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
ZHF: https://github.com/NixOS/nixpkgs/issues/199919

At #ZurichZHF hackathon, I started working on this, since it was the most problematic dependency according to [Nix Review Tools Report](https://malob.github.io/nix-review-tools-reports/nixpkgs:nixpkgs-22.11-darwin/nixpkgs_nixpkgs-22.11-darwin_1786198.html).

Started, because a build takes 8-9 hours on my `aarch64-darwin` machines. So it is probably best to start your review over night with `caffeinate -s nix-build -A python310Packages.tensorflow --keep-failed` where caffeinate ensures that it keeps running during sleep.

This pr depends on important security fixes in https://github.com/NixOS/nixpkgs/pull/201997. So let's get that first merged and then we call in the @NixOS/darwin-maintainers brigade to fix the darwin build here.

This pr works on my `aarch64-darwin` machine but @risicle experienced [failures](https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328251696) on `x86_64-darwin`.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203417
base-commit: d473811bd236aa1e4920597cc9e4580d0d1b3093
