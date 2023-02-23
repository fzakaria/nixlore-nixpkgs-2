From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zsh-nix-shell: changed directory layout
Date: Thu, 23 Feb 2023 10:57:59 +0000
Message-ID: <217826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217826
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zsh-nix-shell is an oh-my-zsh plugin that makes nix-shell invocation to load into zsh rather than bash.

###### Description of changes
Directory layout of this package was not compatible with installation through ohMyZsh.customPkgs option. Description of this mechanism is [here](https://github.com/NixOS/nixpkgs/commit/39b85451de2daa7927629dbac7b641becffc839e). Basically, it uses linkFarm to combine all default ohMyZsh plugins with non-default ones from customPkgs. In order for it to work custom pkgs must conform to the specific directory structure.
Current suggested method of installation for this plugin requires manual source of the plugin file in init script, so I've made a warning inside of an old location and re-directed source call to a new file, this should help users upgrade their config.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217826
base-commit: 443707aac61b424b8fb8c533ccd37b3688e5889c
