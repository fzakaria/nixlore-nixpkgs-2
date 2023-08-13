From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] obs-studio-plugins.obs-move-transition: 2.9.1 -> 2.9.4
Date: Sun, 13 Aug 2023 21:29:48 +0000
Message-ID: <248976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248976
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Assorted fixes and enhancements:
- Move Transition improved nested scene matching
- Fix Move Transition in show and hide transitions
- Move Transition fix potential freeze (deadlock) of OBS
- Move Value add alpha support for color values

I've also added myself as a maintainer, as I maintain several other OBS Studio plugins.

## Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- obs-studio-plugins.obs-move-transition

Output from `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/martin/.cache/nixpkgs-review/rev-f744be0a35e11d157ad780ca33a2c9f5d2b3c8d1-1/nixpkgs 181318cb3c9eb368188138e45b29110619549413
Preparing worktree (detached HEAD 181318cb3c9e)
Updating files: 100% (36630/36630), done.
HEAD is now at 181318cb3c9e Merge pull request #248931 from r-ryantm/auto-update/gotraceui
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/martin/.cache/nixpkgs-review/rev-f744be0a35e11d157ad780ca33a2c9f5d2b3c8d1-1/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff f744be0a35e11d157ad780ca33a2c9f5d2b3c8d1
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/martin/.cache/nixpkgs-review/rev-f744be0a35e11d157ad780ca33a2c9f5d2b3c8d1-1/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
obs-studio-plugins.obs-move-transition (2.9.1 → 2.9.4)

$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/martin/.cache/nixpkgs-review/rev-f744be0a35e11d157ad780ca33a2c9f5d2b3c8d1-1/build.nix
1 package built:
obs-studio-plugins.obs-move-transition

$ /nix/store/5b1lapb1xi45xjdi9gmw6h9za3ywjw3l-nix-2.13.5/bin/nix-shell /home/martin/.cache/nixpkgs-review/rev-f744be0a35e11d157ad780ca33a2c9f5d2b3c8d1-1/shell.nix
```
```
 result
├──  lib
│  └──  obs-plugins
│     └──  move-transition.so
└──  share
   └──  obs
      └──  obs-plugins
         └──  move-transition
            └──  locale
               ├──  de-DE.ini
               ├──  en-US.ini
               ├──  es-ES.ini
               ├──  nl-NL.ini
               ├──  pt-BR.ini
               ├──  ru-RU.ini
               └──  zh-CN.ini
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248976
base-commit: 3b55340933e392ee18e89361c80edb6adc43cc30
