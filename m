From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Tue, 28 Jun 2022 18:42:17 +0000
Message-ID: <179471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation
The goal of this PR is to generalize secrets handling in a way which accompanies [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) well.

Currently, it's up to each and every module to handle secrets individually. This is usually done by providing one option for every secret, each accepting a path to a file which should be read at runtime to fetch the secret value. The modules declare these options explicitly and have to implement a way to read the secrets at runtime.

In this PR I'm trying to move the responsibility of implementing secrets handling from the modules to `pkgs.formats`. This means that when these formats are used, for example in freeform modules, any option can be declared secret if the user so wishes. In turn, this renders the third type of value listed in https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#valuable-options, `Sensitive data, passwords`, unnecessary, as long as the secrets are specified in the configuration file.

###### Implementation

Introduce a new `secret` type and an accompanying `mkSecret` function. Implement handling of secrets in `formats.json`, `formats.ini`, `formats.yaml` and `formats.toml`.

I'm not considering any of this final, hence why it's marked as a draft. I just got it into a working state and figured it was time to ask for opinions before polishing it too much :)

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179471
base-commit: 882a83a355c0253d67ae6c4dd6dc2c2d2eb87967
