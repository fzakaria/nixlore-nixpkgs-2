From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Wed, 03 Aug 2022 09:13:43 +0000
Message-ID: <184978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently `cmctl` displays no real version with the `cmctl version` command.

This PR includes ld flags to encode the version and git commit when building so they are correctly displayed.

Cross reference git commit [here](https://github.com/cert-manager/cert-manager/releases/tag/v1.9.1)

Before PR:
```terminal
$ cmctl version --client
Client Version: util.Version{GitVersion:"canary", GitCommit:"", GitTreeState:"", GoVersion:"go1.18.4", Compiler:"gc", Platform:"linux/amd64"}
```
After PR:
```terminal
$ [nix-shell:~/.cache/nixpkgs-review/rev-a9a6c5d102305af758fb1ca094a8d5323799c1d4-dirty]$ ./results/cmctl/bin/cmctl version --client
Client Version: util.Version{GitVersion:"v1.9.1", GitCommit:"4486c01f726f17d2790a8a563ae6bc6e98465505", GitTreeState:"", GoVersion:"go1.18.4", Compiler:"gc", Platform:"linux/amd64"}
```
This is the same output when downloading the [releases version](https://github.com/cert-manager/cert-manager/releases/tag/v1.9.1):
```terminal
$ ./cmctl version --client
Client Version: util.Version{GitVersion:"v1.9.1", GitCommit:"4486c01f726f17d2790a8a563ae6bc6e98465505", GitTreeState:"", GoVersion:"go1.18.3", Compiler:"gc", Platform:"linux/amd64"}
```
---

**Note**: I've gone and hard coded the git commit. I do not know of a way to reference a GitHub tagged revision, and then be able to reference the resulting git _commit_. Perhaps there is a trick I am missing.

/assign @superherointj

---

    Adds an `update.sh` script which can be used to update the version of
    cmctl. Will automatically fetch the latest semvar release of cmctl, and
    update hashes accordingly in `default.nix`.

---

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
~- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))~
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/184978
base-commit: 26a1251e03092d97168b28cf92f05a493a886323
