From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] openjdk[8, 11, 16]: add zulu javaFx on darwin
Date: Wed, 24 Nov 2021 17:08:35 +0000
Message-ID: <147275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147275
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I needed a jdk with javaFX.

However, I only realized now that there exists also [zulu](https://github.com/NixOS/nixpkgs/blob/20a166d2603d76cba39ecbb8cb5907b34e59e457/pkgs/development/compilers/zulu/default.nix), which does kind of the same thing for linux and darwin x86_64 but not aarch64-darwin :sweat_smile:.

What is the general roadmap here? I am already confused but propose some options to get a discussion going:

1. add javaFX (this) and aarch64-darwin to [zulu](https://github.com/NixOS/nixpkgs/blob/20a166d2603d76cba39ecbb8cb5907b34e59e457/pkgs/development/compilers/zulu/default.nix) and remove [openjdk/darwin](https://github.com/NixOS/nixpkgs/blob/20a166d2603d76cba39ecbb8cb5907b34e59e457/pkgs/development/compilers/openjdk/darwin/default.nix)
2. keep them both like now
3. wait until someone packages a source build of openjdk on darwin (what is the difficulty there? impure Xcode dependency?)

Option 3 seems like a lot of work, so rather a long-term goal. Besides, it may be beneficial to have both openjdk source builds and pre-built zulu builds in nixpkgs. So what is the difference between [openjdk/darwin](https://github.com/NixOS/nixpkgs/blob/20a166d2603d76cba39ecbb8cb5907b34e59e457/pkgs/development/compilers/openjdk/darwin/default.nix) and [zulu](https://github.com/NixOS/nixpkgs/blob/20a166d2603d76cba39ecbb8cb5907b34e59e457/pkgs/development/compilers/zulu/default.nix)?

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147275
base-commit: 47ae9997ab257dc46903a56a9ffa8b4e518e0c38
