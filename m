From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/docs: add a ctags script for nixos options
Date: Thu, 29 Dec 2022 00:00:41 +0000
Message-ID: <208173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208173
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is basically the change made by https://github.com/NixOS/nixpkgs/pull/65024

This branch is very WIP and I'm frankly not sure when I'll get back to it. For instance, I'm not sure where to put the script in the tree right now as it's late and I'm tired.

to use it:
```
$ nix eval --raw --expr '(import ./opts-tags.nix).tags' --impure > opts-tags
```
then you can configure your editor, for instance with `'tags'` in vim, to load tags from that file (as well as [nix-doc](https://github.com/lf-/nix-doc) generated nix function ctags!)

output looks like this:
```
dev/nixpkgs - [nixos-tags●] » head opts-tags
_module.args    /home/jade/dev/nixpkgs/lib/modules.nix  157
_module.check   /home/jade/dev/nixpkgs/lib/modules.nix  221
_module.freeformType    /home/jade/dev/nixpkgs/lib/modules.nix       228
_module.specialArgs     /home/jade/dev/nixpkgs/lib/modules.nix       244
appstream.enable        /home/jade/dev/nixpkgs/nixos/modules/config/appstream.nix    6
assertions      /home/jade/dev/nixpkgs/nixos/modules/misc/assertions.nix     9
```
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208173
base-commit: 848219e767d29102979429a39a3d29e9eb533164
