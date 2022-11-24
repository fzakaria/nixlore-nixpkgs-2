From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lispPackages_new.sbclPackages.cl-sat: fix build failure
Date: Thu, 24 Nov 2022 19:46:41 +0000
Message-ID: <202726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202726
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fix build failures in dependencies of `lispPackages_new.sbclPackages.cl-sat`. These packages need runtime dependencies present when loading the systems, so we need to make sure that these dependencies are actually propagated and taken into account when building a `lispWithPackages`.

This also brings down the number of failing packages below `lispPackages_new` from 400 to 39 (apparently, it's still WIP, so that should be fine, cf. #155851).

Tests for `cl-sat` and its dependencies can be run as follows:
```
nix-shell -p "lispPackages_new.sbclWithPackages (p: [ p.cl-sat_dot_test p.cl-sat_dot_minisat p.cl-sat_dot_minisat_dot_test p.cl-sat_dot_glucose p.cl-sat_dot_glucose_dot_test ])" --run "sbcl --script" <<EOF
(require 'asdf)
(asdf:load-system :cl-sat.minisat)
(asdf:load-system :cl-sat.glucose)
(asdf:test-system :cl-sat)
(asdf:test-system :cl-sat.minisat)
(asdf:test-system :cl-sat.glucose)
EOF
```
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202726
base-commit: e31777a12c0d9ae08fbe4d15a3ed2c2df451e18e
