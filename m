From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: build full TEXMFROOT for non-relocated packages
Date: Sun, 16 Apr 2023 21:49:46 +0000
Message-ID: <226536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226536
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes
The 'non-relocated' packages of TeX Live expect to live in `$TEXMFROOT/texmf-dist` (e.g. to search for perl modules). This change builds TEXMFROOT instead of just TEXMFDIST to accommodate those packages, and obviate the need for patching `fmtutil`.

The fact that `fmtutil` works without any patching doubles up as test, to make sure we don't mess this up in the future.

This unbreaks some other scripts with hardcoded `$TEXMFROOT/texmf-dist`, for instance `pedigree` (which otherwise complains with `compilation aborted`), and it should make `texlive` more robust against new scripts distributed by TeX Live.

PS: TEXMFROOT is also home to the `$TEXMFROOT/tlpkg` folder, so this PR prepares the ground for adding 'tlpkg' containers (in addition to run, doc, source).

PPS: as it happens, `pedigree` uses an hardcoded `$TEXMFROOT/texmf-config`, but that should *really* be `$TEXMFSYSCONFIG` and should probably be fixed upstream.

###### Things done
- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226536
base-commit: b9e9372e6be61a91f0b13fd5eb88b34ccd6d16ff
