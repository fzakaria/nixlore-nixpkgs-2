From: "phantamanta44" <phantamanta44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maude: 3.1 -> 3.3
Date: Mon, 03 Apr 2023 10:18:39 +0000
Message-ID: <224455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224455
X-GitHub-Login: phantamanta44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Bumps the `maude` package to 3.3, [the latest available release](https://github.com/SRI-CSL/Maude/releases/tag/Maude3.3).

Also bumps Full Maude to 3.2.1, [the latest available release at this time](https://maude.cs.illinois.edu/w/index.php/Maude_download_and_installation).

Because of a new test (namely, [`tests/Misc/fileTest`](https://github.com/SRI-CSL/Maude/blob/ee2514f6fc0c3f082d8238a4ee6292bbacd42013/tests/Misc/fileTest.maude)) which expects the build to occur in a subdirectory and which fails otherwise, I've also modified the pre-configuration hook so that it creates and enters the `Opt/` subdirectory before beginning the build process. This is the subdirectory recommended in [the `INSTALL` document in the Maude repository](https://github.com/SRI-CSL/Maude/blob/ee2514f6fc0c3f082d8238a4ee6292bbacd42013/INSTALL#L178).

###### Things done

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224455
base-commit: 82ebf4dfae38cb30845263371cf536e68c6af1c9
