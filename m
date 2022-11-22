From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages: adopt maintainership of core haskell infra pkgs from peti
Date: Tue, 22 Nov 2022 18:43:11 +0000
Message-ID: <202386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202386
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on matrix we should probably reduce the noise for peti somewhat. I have already adopted some packages that essentially belong to @NixOS/haskell and it mostly matters that *someone* is pinged. Also empirically I work the most on cabal2nix & friends :)

My proposal would be to leave the packages peti is (sole) hackage maintainer for in his hand, since there is not much we can do anyways. He seems to be monitoring GitHub notifications at least occasionally.

This means we leave…

* funcmp
* cabal2spec
* hopenssl
* hsdns
* hsemail
* hsyslog
* logging-facade-syslog
* nix-paths (this should maybe be adopted by someone?)
* titlecase

as they are. We need people willing to adopt:

* [x] git-annex (has 1 maintainer already)
* [x] hledger (has 1 maintainer already)
* [ ] hledger-interest
* [x] hledger-ui
* [x] hledger-web
* [x] pandoc (has 1 maintainer already)
* [ ] structured-haskell-mode
* [ ] xmonad
* [ ] xmonad-contrib

I have adopted hledger as well as I use it occasionally, but more help would be nice I don't use any of the other packages and am not interested in a cutting edge hledger, maybe @DamienCassou? Same for pandoc, I guess, maybe @jtojnar?

###### Description of changes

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202386
base-commit: 26f659e65f326b9f134e625dadcfa0881ec4e545
