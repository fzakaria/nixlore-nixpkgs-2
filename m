From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] update-python-libraries: always check PyPI
Date: Mon, 08 May 2023 18:12:42 +0000
Message-ID: <230747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230747
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Also support more Git-based fetchers. Logic for handling Git-based
fetchers is rewritten to first check PyPI for releases, then fall back
to GitHub releases and Git tags. `meta.pypiName` is added to some
packages with Git-based fetchers to facilitate this; if absent, `pname`
is used as the PyPI name by default.

Close #230424.

Other than the packages touched here directly, a few examples that didn't update before but do now:
```
# releases on PyPI but not GH
nix-shell maintainers/scripts/update.nix --argstr package python310Packages.aria2p
nix-shell maintainers/scripts/update.nix --argstr package python310Packages.eth-account

# use attr_path more consistently
nix-shell maintainers/scripts/update.nix --argstr package python310Packages.django_treebeard
nix-shell maintainers/scripts/update.nix --argstr package python310Packages.flask_marshmallow

# support more Git-based fetchers
nix-shell maintainers/scripts/update.nix --argstr package python310Packages.nbxmpp

# support Python applications not in `python3Packages`:
nix-shell maintainers/scripts/update.nix --argstr package aws-sam-cli
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/230747
base-commit: 9f74725df1466e0575cc9f5e8fd17cb15946c5ae
