From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] multimc: init
Date: Sat, 19 Feb 2022 21:56:12 +0000
Message-ID: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This package provides MultiMC, a popular alternative Minecraft launcher,
packaged in a way that is approved and supported by upstream. The package
includes a script which will download the official binaries from upstream and
install to `~/.local/share/multimc`, as well as a `.desktop` file, and an FHS
environment which mimics the environment MultiMC expects.

Obviously this is not exactly in line with the ideal way to package software
for NixOS, but this particular software relies on multiple 3rd parties who
often introduce breaking changes with little to no notice, and as such,
upstream has requested that it be packaged in a way that allows it to
self-update, so that these breaking changes can be resolved quickly without
having to wait on distro package updates.

This package also provides an argument for managing which versions of Java are
made available to MultiMC. This is done by adding them to `/opt/jdks` in the
FHS environment, which is one of the paths MultiMC searches for Java installs.
This allows MultiMC to have a consistent path to the JRE that doesn't change
when NixOS updates Java. It also provides an argument to configure extra JREs
for users who want them.

The FHS chroot environment includes all of the necessary libraries for vanilla
Minecraft, as well as most mods, but it is possible for some mods to introduce
their own native libraries with additional dependencies, so this package also
provides an argument for adding extra packages to the environment.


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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [X] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [X] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160960
base-commit: 451c27fb70610188d44e9f24b2fd89b390eb4e96
