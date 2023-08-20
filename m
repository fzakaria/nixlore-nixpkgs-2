From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pip: generate and install man pages
Date: Sun, 20 Aug 2023 18:40:41 +0000
Message-ID: <250398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Generates pip man pages following the arch pip package or the sketch of a working change. As this is a change to pip's definition the full build hasn't been tested on a machine I own.

1. Move scipy onto `pypaInstallHook` avoiding infinite recursion from `pipInstallHook` when scipy is pulled in via `checks` in either `myst-parser` or `sphinx`
2.  Add `sphinxcontrib-towncrier` based on the [arch package](https://gitlab.archlinux.org/archlinux/packaging/packages/python-sphinxcontrib-towncrier)
3. Invokes and `pip_sphinxext.py` to build and pass definitions to `sphinx`.

Couple things are some amount of incomplete

1. sphinx package references some? but no where near all sphinx packages
2. patch to `sphinxcontrib-towncrier` is blindly copied
3. `intersphinx` is part of the pip docs and wants to pull references from the internet. `pythonDocs` appears to have the needed python object file reference but `pypug` is not? currently packaged.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250398
base-commit: 7a7eb8509cdef4a14a9eac385fba11387312f5d9
