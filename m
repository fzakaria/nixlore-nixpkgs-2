From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 11:42:46 +0000
Message-ID: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Native support for Apple's new CPU architecture.

Included here is a cross compiled bootstrap tools, and native stdenv based on them. Since there are no open source components for Big Sur, this relies almost entirely on the Apple SDK for Big Sur. It also includes helper utilities written by myself, for the purpose of generating ad-hoc signatures ([`sigtool`](https://github.com/thefloweringash/sigtool)) and rewriting framework re-exports to fit into nixpkg's frameworks structure ([`rewrite-tbd`](https://github.com/thefloweringash/rewrite-tbd)).

Presently very few packages build. In a number of cases the upstream projects do not have support, and we'll likely to have wait or backport fixes. Failing packages I've noticed include python, neovim, and ctags.

I've added a review for some of the points I'd like help with.

For signing, it looks like upstream cctools-port has [support](https://github.com/tpoechtrager/cctools-port/blob/634a084377ee2e2932c66459b0396edf76da2e9f/cctools/ld64/src/ld/ld.cpp#L1438-L1448) based on [`ldid`](https://github.com/tpoechtrager/ldid). I made my implementation as part of investigating the requirements on the dtk, and before I was aware of an existing one. I'm not really attached to either implementation. The best possible outcome would be that Apple releases an open source version with signing but I don't know if that's a reasonable expectation.

Pre merge tests: https://gist.github.com/thefloweringash/62d7b3f3e71cdc97c92fdcd320a492ad. These check the darwin bootstrap tools and resulting stdenv for x86_64-darwin and aarch64-darwin.

###### Related pull requests:
 - [ ] #110914 - darwin cross compilation fixes in llvm packages
 - [x] #100574 and an improved version #111487 - cross compilation of llvm packages
 - [x] #111988 - iron out darwin versions (`-macos_version_min`, `-platform_version`, `-sdk_version`, etc)
 - [x] #114817 - define `darwinArch` and set `-arch` in {bintools,cc}-wrapper
 - [ ] #85151 - changes required to updated clang 9 (this branch uses clang 11, so these changes should be relevant)
 - [ ] #110571 - support for  gcc 10 and clang 11's new defaults of `-fno-common`
 - [x] #112475 - gnu-config update for apple silicon definition
 - [x] #111431 - autoconf update
 - [x] #115911 - avoid cross compiling perl

Some of these are included (in some form) here, but once these are merged this branch can be rebased on them and become more manageable.

###### Current Known Blockers
- [ ] Trusted bootstrap tools
- [x] Evaluation errors

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105026
base-commit: 21541fc97cd154c2c9b396334f451e008c36aa09
