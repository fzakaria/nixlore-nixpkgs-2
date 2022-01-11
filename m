From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] JupyterHub module improvements
Date: Tue, 11 Jan 2022 16:28:56 +0000
Message-ID: <154598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154598
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aim of these improvements is to make JupyterHub more secure, support
more spawners (including Docker) and make it more smart for common use
cases.

* Change the default spawner from SystemdSpawner to SudoSpawner. This
allows us to run jupyterhub as non-root user, which should greatly
improve overall security. The only binary that is run with elevated user
privileges is `sudospawner`, which (hopefully) only allows limited
number of operations, such as spawning kernels for different users.
SystemdSpawner is still supported and can be chosen using the
configuration option. In this case jupyterhub is run as root user. No
user data migration is needed, only the method itself of spawning singleuser
notebooks is different.
* Add support for DockerSpawner, using as foundation excellent [work](https://github.com/acelpb/acelpb/blob/e538241d6f1ec81b63274f3dd14448ea599c8cb3/modules/jupyterhub.nix)
by @acelpb. Extra features include hub IP address detection, creation of home and shared
data directories and periodic cleanup of images so that they are kept up
to date.
* Automatically include needed Python packages and configuration for
some spawners and authentication modules. To make that possible we
deprecate `jupyter{lab,hub}Env` options in favor of more composable
`jupyter{lab,hub}ExtraPackages`.
* Drop `stateDirectory` option as possible gains from it (IMO) don't
justify increased module complexity.
* Small style changes.

We also update, add and fix several packages to get all this working.

###### Motivation for this change

Merge our custom JupyterHub module and @acelpb's work into mainline NixOS one with additional improvements.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154598
base-commit: b289230448880654a400ce194e1a60731eba973f
