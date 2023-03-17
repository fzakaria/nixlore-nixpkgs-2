From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] SPSDK fix and Pynitrokey 0.4.31 -> 0.4.34
Date: Fri, 17 Mar 2023 13:52:49 +0000
Message-ID: <221656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221656
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Relax more dependencies in python3Packages.spsdk as it is broken:
- pycryptodome:  expected <v3.17, nixos provides v3.17 ([changelog](https://github.com/Legrandin/pycryptodome/blob/master/Changelog.rst))
- typing-extensions: expected <v4.5, nixos provides v4.5 ([changelog](https://github.com/python/typing_extensions/blob/main/CHANGELOG.md))

Update pynitrokey to v0.4.34 ([changelog](https://github.com/Nitrokey/pynitrokey/releases))
- Re-order dependencies to match pyproject.toml in pynitrokey
- Relax dependencies in pynitrokey:
  - typing-extensions: expected v4.3.x, nixos provides v4.5 ([changelog](https://github.com/python/typing_extensions/blob/main/CHANGELOG.md))
  - python-dateutil: expected v2.7.x, nixos provides 2.8.2 ([changelog](https://github.com/dateutil/dateutil/releases))

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

closes https://github.com/NixOS/nixpkgs/pull/222465

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221656
base-commit: 22071c835f93ac6728ba23ccac108b6bfeb9a818
