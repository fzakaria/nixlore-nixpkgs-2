From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python39Packages.jupyter-client: Fix build for Python 3.9
Date: Fri, 05 May 2023 19:54:50 +0000
Message-ID: <230180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230180
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Jupyter fails to build on Python 3.9 with
```
ERROR: Could not find a version that satisfies the requirement importlib-metadata>=4.8.3; python_version < "3.10" (from jupyter-client) (from versions: none)
ERROR: No matching distribution found for importlib-metadata>=4.8.3; python_version < "3.10"
error: builder for '/nix/store/ia5pd064xw6yyi4z5yqqxak36zgvwvps-python3.9-jupyter_client-8.0.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ck1z2184lljmi9phbbck9v45gwh4xp8h-python3-3.9.16-env.drv' failed to build
```
This adds the missing `importlib-metadata` dependency for python < 3.10 for those who need to still use 3.9.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230180
base-commit: 8e5ce4ae195f2eb07aa205259e6c2a093866a36f
