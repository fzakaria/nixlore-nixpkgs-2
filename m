From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sapling: fix on macOS
Date: Fri, 25 Nov 2022 00:29:35 +0000
Message-ID: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixed compilation of Sapling on Darwin. One small problem is that it doesn't actually work at all: when I run `sl clone https://github.com/nixos/nixpkgs` it completes instantly (it shouldn't be *that* fast) and has no working tree or history. However, I think that this is a useful starting point for people to debug further, so I'm posting this as-is.

Fixes #202703

Here's what it does:
```
~/dev » ~/dev/nixpkgs/result/bin/sl clone https://github.com/lf-/dotfiles 
~/dev » cd dotfiles
dev/dotfiles » ls
dev/dotfiles » tree .sl
.sl
├── 00changelog.i
├── config
├── reponame
├── requires
├── store
│   ├── metalog
│   │   ├── blobs
│   │   │   ├── index2-id
│   │   │   ├── log
│   │   │   ├── meta
│   │   │   └── rlock
│   │   └── roots
│   │       ├── index2-reverse
│   │       ├── log
│   │       ├── meta
│   │       └── rlock
│   └── requires
└── treestate

5 directories, 13 files
dev/dotfiles » ~/dev/nixpkgs/result/bin/sl log                                   
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/202754
base-commit: 706e3d106128781055fc838f6b97df6e034375a0
