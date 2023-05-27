From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pkgsCross.mingwW64.haskellPackages.hakyll: Fix build
Date: Sat, 27 May 2023 10:22:00 +0000
Message-ID: <234403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234403
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently stuck on building GHC.

`pkgsCross.mingwW64.haskellPackages.hakyll` fails due to the build system enabling terminfo in stage1 for some reason.

`pkgsCross.mingwW64.haskell.packages.ghcHEAD.hakyll` fails with:

> Command line: _build/stage0/bin/x86_64-w64-mingw32-ghc -Wall -Wcompat -hisuf p_hi -osuf p_o -hcsuf p_hc -static -prof -hide-all-packages -no-user-package-db '-package-env -' '-package-db _build/stage1/inplace/package.conf.d' '-this-unit-id template-haskell-2.20.0.0-inplace' '-package-id base-4.18.0.0-inplace' '-package-id ghc-boot-th-9.7-inplace' '-package-id ghc-prim-0.10.0-inplace' '-package-id pretty-1.1.3.6-inplace' -i -i/build/ghc-983ce55/_build/stage1/libraries/template-haskell/build -i/build/ghc-983ce55/_build/stage1/libraries/template-haskell/build/autogen -i/build/ghc-983ce55/libraries/template-haskell/vendored-filepath -i/build/ghc-983ce55/libraries/template-haskell -Irts/include -I_build/stage1/libraries/template-haskell/build -I/build/ghc-983ce55/libraries/base/include -I/build/ghc-983ce55/_build/stage1/libraries/base/build/include -I/build/ghc-983ce55/libraries/ghc-bignum/include/ -I/build/ghc-983ce55/_build/stage1/libraries/ghc-bignum/build/include/ -I/nix/store/b50ksnrv3j62i8l6im7ylpzmks87399i-libffi-x86_64-w64-mingw32-3.4.4-dev/include -I/build/ghc-983ce55/rts/include -I/build/ghc-983ce55/_build/stage1/rts/build/include -optP-include -optP_build/stage1/libraries/template-haskell/build/autogen/cabal_macros.h -outputdir _build/stage1/libraries/template-haskell/build -fdiagnostics-color=always -Wall -this-unit-id template-haskell -XHaskell2010 -XImplicitPrelude -no-global-package-db -package-db=/build/ghc-983ce55/_build/stage1/inplace/package.conf.d -ghcversion-file=rts/include/ghcversion.h -ghcversion-file=rts/include/ghcversion.h -Wnoncanonical-monad-instances -optc-Wno-error=inline -optP-Wno-nonportable-include-path -c libraries/template-haskell/Language/Haskell/TH/Syntax.hs -o _build/stage1/libraries/template-haskell/build/Language/Haskell/TH/Syntax.p_o -fsplit-sections -O -H64m -O2 -haddock -fPIC -fexternal-dynamic-refs -Wno-deprecated-flags
> ===> Command failed with error code: 1
> /nix/store/rnzfw6dkx6nkrfdd2l3hxa223dxbv1c0-x86_64-w64-mingw32-binutils-2.40/bin/x86_64-w64-mingw32-ld: _build/stage1/libraries/template-haskell/build/Language/Haskell/TH/Syntax.p_o: too many sections (41875)
> /nix/store/rnzfw6dkx6nkrfdd2l3hxa223dxbv1c0-x86_64-w64-mingw32-binutils-2.40/bin/x86_64-w64-mingw32-ld: final link failed: file too big
> `x86_64-w64-mingw32-ld' failed in phase `Merge objects'. (Exit code: 1)
> 0;Finished in 32m34sCommand failed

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234403
base-commit: 631bba9bb043bd0b6e56c94b04a728c7845c7588
