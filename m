From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 01:35:00 +0000
Message-ID: <129289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes binary GHCs segfaulting on `pkgsMusl`. See #129247, #118731.

All Nix-built Haskell compilers build now on `pkgsMusl`:
```sh
NIX_PATH=nixpkgs=. nix-build --no-link --expr 'with import <nixpkgs> {}; { inherit (pkgsMusl.haskell.compiler) ghc884 ghc8104 ghc901 ghcHEAD; }'
```
Key changes included (see commits for details):

* Switch `ghc8102Binary` to use GHC HQ musl bindist instead of patching glibc bindist with musl.
* Use this better binary bindist to bootstrap all nix-built GHCs for `pkgsMusl`
* Add missing `hardeningDisable = [ "pie" ]` where needed.
* Swith to build GHC without sphinx by default for musl (cross already does this) to avoid huge amount of build dependencies, some of which may not work with musl yet (or break frequently). This will reduce maintenance burden for projects like [`static-haskell-nix`](https://github.com/nh2/static-haskell-nix/) significantly, and make it cheaper to build musl-based GHC on Hydra.
  * Add new options to control this.
* Add new structure to declare which `ncurses` version and similar dependencies the bindists have, and a `postUnpack` step to ensure at build time that those are actually correct.
  * The build now complains when your expectation is wrong regarding what `ncurses` a bindist needs.
* Fix i686 build of `ghc8102Binary` as a drive-by contribution.
* Lots of explanatory extra comments.

###### Extra review needed for

* My usage of `buildPlatform`, `targetPlatform` etc.
* There are some some cross options that I slightly touch. People who care about cross Haskell should ideally check out if everything remains working.

###### TODO

* [x] I need some help to make the Hydra evaluation correct, see top `WIP` commit.
  * provided by @sternenseemann in https://github.com/NixOS/nixpkgs/pull/129289#pullrequestreview-699418026

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

CC people who care about this and may want to try whether it breaks anything, and others qualified to review:

@NixOS/haskell @expipiplus1 @peti @bgamari @nomeata @domenkozar @cdepillabout @dtzWill @lunaris @NorfairKing @maralorn @sternenseemann @dtzWill @Ericson2314 @matthewbauer @aveltras

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129289
base-commit: d136ae17bc720b93f99333e950839c464c41b716
