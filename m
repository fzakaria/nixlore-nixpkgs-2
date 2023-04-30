From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] or-tools, protobuf: remove dev output
Date: Sun, 30 Apr 2023 16:54:59 +0000
Message-ID: <229148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229148
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I added `dev` outputs to `or-tools` and `python3Packages.protobuf` in #205199 to fix build-platform contamination while cross-compiling, but this has caused some unforeseen problems that I don't have time to look into fully right now. Therefore, this PR just removes the `dev` outputs, which should fix the builds but will make build-platform protobuf part of the `or-tools` runtime closure when cross-compiling.

Adding a `dev` output to `or-tools` breaks downstream packages because `or-tools` has buggy CMake scripts that don't respect `CMAKE_INSTALL_INCLUDEDIR`, which needs to be fixed upstream. See: https://github.com/NixOS/nixpkgs/pull/224312#issuecomment-1528873826

protobuf's `dev` output causes issues with `makePythonPath` and/or `requiredPythonModules` which aren't expecting split outputs. This looks like a bug in those functions, but I don't have time to investigate right now. See: https://github.com/NixOS/nixpkgs/pull/205199#issuecomment-1526602718

cc @mweinelt @hzeller

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229148
base-commit: cd72014a8778cbc1007f66acb2b79ec1fac8e8cc
