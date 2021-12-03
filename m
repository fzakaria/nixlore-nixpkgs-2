From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neovim: prepend `extraMakeWrapperArgs` in wrapper with a space
Date: Fri, 03 Dec 2021 10:55:00 +0000
Message-ID: <148409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148409
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

When having an expression like

    with import ./. {};
    neovim.override {
      extraMakeWrapperArgs = "--prefix PATH : /foo/bar";
    }

the derivation builds fine on 21.05, but breaks on 21.11 with

    Builder called die: makeWrapper doesn't understand the arg PATH
    Backtrace:
    105 makeWrapper /nix/store/6rnp1psxb8lhyrgfaif9hvs94anvs3hg-hook/nix-support/setup-hook
    12 source /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90
    1306 genericBuild /nix/store/bk68rnn1hc3nvy64snpiklidxkiw7wry-stdenv-linux/setup
    2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

This is because now the invocation of `makeWrapper` in the builder looks
like

    '--prefix' 'LUA_CPATH' ';' '/nix/store/jxz9x9xp1ss6w06022c2dljjnhqqmck1-luajit-2.1.0-2021-10-27-env/lib/lua/5.1/?.so'--prefix PATH : abc

So basically a space is missing in the concatenation which was most
likely forgotten during one of the most recent refactorings[1].

[1] c73371e04b97493a34ac24ca09abc6a726d07697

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148409
base-commit: 7fff1e9c0c77a22c83504bf9ba63c3c949bd66f0
