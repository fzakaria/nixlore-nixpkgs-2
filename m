From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Wed, 23 Sep 2020 08:02:57 +0000
Message-ID: <98541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is an implementation of Text API (tapi, or `.tbd` files) based stdenv and Frameworks for Darwin. Closes #91748 and #19906.

As of Big Sur the macOS filesystem no longer contains `.dylib` files and instead has a precomputed dyld cache. As a result the nixpkgs stdenv cannot link on Big Sur which vastly reduces the usability.

Apple's SDK uses Text API descriptions of the contents of shared libraries.  These `.tbd` files are straightforward YAML, can be passed directly to the linker and behave exactly like having `.dylib` or framework files. The current implementation of the Darwin stdenv uses a combination of proxy dyld libraries and direct symlinks to system libraries. Switching from the proxy libraries and symlinks to linking against these `.tbd` files is an improvement to compatibility and reproducibility.

There are two main options for sources of `.tbd` files: Apple's SDK, or generating them from an existing installation of macOS via `tapi stubify`. I assert that generating them is less likely to cause legal complications than deriving them from Apple's SDK. The [darwin-stubs][] repository contains appropriate stubs generated from macOS 10.12.6. Technically either source should be trivially interchangeable so we're not locked into either here.

If this branch is merged, then nixpkgs will be usable on Big Sur but not bootstrappable. The bootstrap environment requires the construction of a libSystem proxy in order to run the bootstrap tools. This shouldn't be much of a problem since a usable stdenv will be available from the binary cache. The easy solution is to regenerate the bootstrap tools once again after these changes have propagated.

I've spent some time testing on Big Sur and have been able to build my regular nix-darwin system closure which includes components written in rust, go, haskell (ghc), ruby, python, and using qt5. Note that the qt5 patch included here is the simplest thing that can work and is not generally applicable to upstream. I'm assuming upstream will produce a correct fix soon.

Prerequisites:
 - [x] Transfer https://github.com/thefloweringash/darwin-stubs to the NixOS GitHub organization
 - [x] Wait for staging to be merged to master for bootstrap-tools changes in #93912
 - [ ] Review and merge "stdenv/darwin: put compiler-rt into bootstrap tarball" #94426
 - [x] Update bootstrap tools from hydra, ~including review and merge of "stdenv/darwin: assemble full clang toolchain" #94427~

This PR will need to be updated after these prerequisites are satisfied. Opening now as a draft to have a description of the overall plan and to tie the prerequisites together.

cc @matthewbauer and @LnL7

[darwin-stubs]: https://github.com/thefloweringash/darwin-stubs

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98541
base-commit: ca6e7454a46ae484505c697e09b5a814320ec640
