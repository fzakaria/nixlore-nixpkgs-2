From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Sun, 15 Jan 2023 12:43:34 +0000
Message-ID: <210902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updates and fixes `tvbrowser` (previously `tvbrowser-bin`), and add a simple test derivation to verify basic functionality.

`tvbrowser-bin` was broken since https://github.com/NixOS/nixpkgs/commit/48978fb8d0696d10e7bba6b3226358a682a2cb91 .  The pull request at hand fixes the package and introduces the following improvements:

* Update to current version 4.2.7.  This version is compatible with current `jre` and thereby fixes the package.
* Switch to a build from source instead of using pre-build jar files.  This is the reason for renaming the package to `tvbrowser`.  This is mentioned in the release notes; an alias is added.
* Use the `.desktop` file that is created by the build process instead of creating our own.
* Use the wrapper script that is created by the build process.
* Move output files from `/share/java/tvbrowser` to `/share/tvbrowser`.
* Update/Extend `meta` attributes.
* Add a simple test derivation that verifies the main program opens its windows.

To facilitate bisections, the changes are divided into separate commits.  More details on the rationale behind these changes are given in the commit messages.

###### Notifying maintainer

Dear @jfrankenau, maybe you can have a look and provide a review.  Given this package was broken for several years and this pull request introduces significant changes, I took the liberty of adding myself as co-maintainer.  I hope you don't mind.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- tvbrowser-bin

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- tvbrowser

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210902
base-commit: c0c4f25067fd82ef9e0be6245abf236aa0623c55
