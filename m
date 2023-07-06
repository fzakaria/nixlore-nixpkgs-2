From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] vimPlugins.chadtree: add python dependencies
Date: Thu, 06 Jul 2023 07:39:07 +0000
Message-ID: <241834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241834
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR is about two vim plugins from [ms-jpq](https://github.com/ms-jpq):
- [chadtree](https://github.com/ms-jpq/chadtree)
- [coq_nvim](https://github.com/ms-jpq/coq_nvim)

Both rely on the same python dependencies:
- pyyaml (which is already nicely packaged in `nixpkgs`)
- [pynvim_pp](https://github.com/ms-jpq/pynvim_pp)
- [std2](https://github.com/ms-jpq/std2)

In https://github.com/NixOS/nixpkgs/pull/223056, I packaged those two last python packages "inline" in the `overrides.nix` file.
The objective of this current PR is to also patch `vimPlugins.chadtree` to use those packaged dependencies instead of relying on a fragile runtime venv-based installation.

Here is the list of changes introduced:
- Package `std2` individually as `python3Packages.std2`
- Package `pynvim_pp` individually as `python3Packages.pynvim-pp`
- Change the override definition of `vimPlugins.coq_nvim` to use those two nix packages
- Rename `vimPlugins.chad` to `vimPlugins.chadtree`. (Do not worry, I also have set an alias `chad = chadtree`)
- Patch `vimPlugins.chadtree` in `overrides.nix` to use the nix packages for its python dependencies. The necessary code patch has also been included to ignore venv detection at runtime.

###### Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241834
base-commit: 184b3b322e485610e04f7ea217c81264ad50db12
