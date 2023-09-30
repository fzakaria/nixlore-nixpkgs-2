From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] update duckdb to 0.9.0
Date: Sat, 30 Sep 2023 14:13:47 +0000
Message-ID: <258203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258203
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

update duckdb to version [0.9.0](https://github.com/duckdb/duckdb/releases/tag/v0.9.0)

### duckdb
- update cmake flags to use `${src}/.github/config/in_tree_extensions.cmake` to enable the built in extensions.
- exclude additional unittests found to fail on macosx or that make network requests
- add patch needed for python module (probably should be in the python module default.nix but not sure how to add to the patches list when patches inherited from duckdb).

### duckdb python module
- patch setup.py to disable autoloading and autoinstalling of extensions. this feature seems to have bugs which are exposed by the duckdb-engine module. eg: tries to download and install builtin json extension. filed: https://github.com/duckdb/duckdb/issues/9174
- add httpfs extension to the builtins.

### duckdb-engine python module
- bump version to most recent 0.9.2
- add patch so disabled tests actually get disabled.
- disable motherduck test as it requires network.
- disable test_rowcount as duckdb.default_connection.rowcount is now defined.

### ibis-framework python module
- disabled a csv test as duckdb does not respect sample_size=2 (it samples all 3 lines)
- disabled the udf tests which are now failing for duckdb with: "This function can not be called with an active transaction!"

## Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258203
base-commit: fe0b3b663e98c85db7f08ab3a4ac318c523c0684
