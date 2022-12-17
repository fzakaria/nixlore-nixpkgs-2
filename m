From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [DRAFT] forgejo: init at 1.18.0-rc1-1
Date: Sat, 17 Dec 2022 07:29:15 +0000
Message-ID: <206493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206493
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[Forgejo](https://forgejo.org) is a new fork of [Gitea](https://gitea.io) by the people at [Codeberg](https://codeberg.org), designed to try and make a new place where the Gitea community can come together and control their project again. Codeberg themselves have stated that once Forgejo releases its first stable version, they will be switching over.

Forgejo is a soft-fork as of currently, so it shares the vast majority of its code base with Gitea, so most of the work done in this PR is just duplicating the existing things for Gitea and editing text. That being said, since Forgejo has not yet released its first stable release, I intend on keeping this PR as a draft until that happens. (Also allows for time for feedback, and for making finishing touches.)

Announcement Blog Posts:
https://blog.codeberg.org/codeberg-launches-forgejo.html
https://forgejo.org/2022-12-15-hello-forgejo/

###### TODO
- [ ] Duplicate Gitea tests
- [ ] Add release notes entry for module
- [ ] Bump to first stable release when it happens
- [ ] Change URL to not need to be manually replaced each update (See https://codeberg.org/forgejo/forgejo/issues/128)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/206493
base-commit: 88b247060b10b9935e25063fa033859446701c3a
