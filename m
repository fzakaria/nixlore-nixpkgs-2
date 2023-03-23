From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] tiledb: 2.3.3 -> 2.8.3, spdlog: 1.10.0 -> 1.11.0, spdlog_0: remove
Date: Thu, 23 Mar 2023 01:02:19 +0000
Message-ID: <222632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222632
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- update tiledb to a version compatible with spdlog, unpin from spdlog_0.
  More recent versions of tiledb exist, but 2.8.3 is the last where the dependencies are easy to handle. I didn't manage to build tiledb >= 2.9.0 because of cmake errors and mixed internal and external dependencies. So I chose the "quick" route and bumped the version of tiledb just a bit and not to the latest possible.
- remove spdlog_0 because it is not used anymore
- update spdlog to the latest release
- cleanup micromamba from a workaround where it used fmt_9 and spdlog used fmt_8. Align both to fmt_9.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux (`pkgsCross.aarch64-multiplatform.spdlog`)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
  - [X] x86_64-windows (`pkgsCross.mingwW64.spdlog`)
  - [X] i686-windos (`pkgsCross.mingw32.spdlog`)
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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222632
base-commit: 0e19daa510e47a40e06257e205965f3b96ce0ac9
