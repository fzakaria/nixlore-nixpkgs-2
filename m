From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] or-tools: add darwin support
Date: Mon, 14 Nov 2022 06:49:38 +0000
Message-ID: <201136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201136
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add support for `or-tools` on Mac. Build was borked because of `@rpath` issues in the generated dynlib and binaries used for testing (`checkPhase` a la `ctest`). This works on my machine so sharing the changes with all.

Some related discussion:
- [cmake MACOSX_RPATH](https://cmake.org/cmake/help/latest/prop_tgt/MACOSX_RPATH.html)
- #30150
- [LLVM mailing list on RPATH](https://lists.llvm.org/pipermail/llvm-dev/2017-October/118049.html)

This also seems to me the lesser of two evils. `fixdarwindylibnames` exists but presents two problems, making it insufficient.
1. the script runs after the `checkPhase`, so I need to run it as the `postBuildHook` as `ctest` uses linked objects and fails to pass.
2. the script only patches `dylib` files. This project creates a large amount of executables that do not get patched and are used by `ctest`. Again failing the `checkPhase`.

Open to thoughts, I'm using it now and it functions well enough.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201136
base-commit: 4f34f4a8633e1f63c1c18c370d63589527f4afd5
