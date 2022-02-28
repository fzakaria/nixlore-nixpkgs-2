From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Throw an error for options without a type
Date: Mon, 28 Feb 2022 21:55:02 +0000
Message-ID: <162271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a revised version of https://github.com/NixOS/nixpkgs/pull/127066, which is a follow-up to #76184. This PR improves the types, error message, documentation and updates it to work with https://github.com/NixOS/nixpkgs/pull/149532.

Warnings are thrown when building the manual. Only options included in the manual are required to have a type specified. E.g. with this `configuration.nix`:
```nix
{ lib, ... }: {
  options.foo = lib.mkOption {};
  config.documentation.nixos.includeAllModules = true;
}
```
building it gives you
```
$ nix-build nixos --arg configuration ./configuration.nix -A config.system.build.manual.manualHTML
building '/nix/store/19s7jd4jxym22pl997070h58h62jawwb-options.json.drv'...
error: option foo has no description
error: option foo has no type. Please specify a valid type,
  see https://nixos.org/manual/nixos/stable/index.html#sec-option-types
Treating warnings as errors. Set documentation.nixos.options.warningsAreErrors to false to ignore these warnings.
```
Closes #76184
Closes #141730
Closes #141760

Ping @dasJ @domenkozar @roberth @primeos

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162271
base-commit: 15e2aa70d2229ae090569f85860e78c9f117bb5b
