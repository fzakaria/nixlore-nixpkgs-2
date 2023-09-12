From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Tue, 12 Sep 2023 03:27:56 +0000
Message-ID: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Some Gemfiles depend on the presence of other files. ej. Depends on .ruby-version to be in the same directory to be able to specify the version from its contents. This is going to be more common now that bundler supports doing so using keyword argument, ie. `ruby file: '.ruby-version'`.

For those scenarios, allow bundlerEnv to take a list as an extra argument, gemfileExtraFiles, to specify a list of files to copy alongside the Gemfile, lockfile and gemset file. That way when the Gemfile is evaluated it will find the file it expects. If the file is not found the ruby version is unset and when bundler tries to validate the ruby version [0] it fails the check and the process aborts. This happens when trying to run a 'binstubed' executable that is bundled with a gem such as rackup.

Closes #181693

[0]: https://github.com/rubygems/rubygems/blob/4bbefa9c4db32ef857d92af5ee5e8f98813cfc5e/bundler/lib/bundler/definition.rb#L429

Note sure if it helps but I've setup this repository to reproduce the issue and test fix https://github.com/PuercoPop/nixpkgs-181693

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254658
base-commit: 8a1734ec9810406427cccff8b2e40eb0d181c2d2
