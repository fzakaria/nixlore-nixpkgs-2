From: "chmod222" <chmod222@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: Adjust Go tags to dynamically link against sqlite
Date: Tue, 21 Mar 2023 11:30:21 +0000
Message-ID: <222339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222339
X-GitHub-Login: chmod222
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit changes the derivations for k3s to prefer dynamically linking against `pkgs.sqlite` as opposed the the current default that leads to a package dependency ([go-sqlite3](https://github.com/mattn/go-sqlite3)) being compiled without any relevant build tags, which it in turn defaults to manually compiling an entire sqlite3 amalgation for itself.

In addition to just linking sqlite3 dynamically, this also fixes k3s filling the system logs with repeated (around every 40 seconds) warning messages caused by the vendored sqlite3 amalgation not being compiled with `SQLITE_ENABLE_DBSTAT_VTAB=1`.

Since this is simply a packaging change, there are no external changes for users of this package except for fewer warnings in the system journal and a slightly smaller package size.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/222339
base-commit: c9ece0059f42e0ab53ac870104ca4049df41b133
