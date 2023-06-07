From: "m0rg-dev" <m0rg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `bootil`: patch for aarch64 support
Date: Wed, 07 Jun 2023 19:53:17 +0000
Message-ID: <236507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236507
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This package has been disabled on `aarch64-linux` since #51813 in 2018, but was not updated to include `aarch64-darwin` in `badPlatforms`, so it's been failing there. While investigating the build failure, I found that it would be trivial to patch `bootil` to compile on aarch64.

The only x86-specific code in `bootil` is in `src/3rdParty/smhasher/Platform.h`, which defines a function which references the x86 `rdtsc` instruction using inline assembly. That function is neither exported nor used by the library itself, so I've patched it out and re-enabled aarch64 compilation.

I've tested compilation of `bootil` on `aarch64-darwin` and `x86_64-linux`, as well as basic functionality of its single dependent package `gmad` ("builds and prints the help message" level, since I'd be astonished if this patch would change functionality and I don't have any idea how to use `gmad`).

I'll probably also send this patch to the [upstream repository](https://github.com/garrynewman/bootil), but it doesn't appear to be extensively maintained and I'm not expecting it to be integrated quickly. If it gets accepted there, I'll come back and update this package.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@AbigailBuccaneer as maintainer for `bootil` and dependent package `gmad`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236507
base-commit: b39bfdc033e1d79f2b58e1630530e5d54b19e698
