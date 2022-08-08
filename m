From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskell.compilers.ghc941: 9.4.0.20220721 -> 9.4.1
Date: Mon, 08 Aug 2022 23:03:08 +0000
Message-ID: <185739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185739
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to start with this. The patches don’t apply any more, so I removed them.

I get the following build error after 10 minutes:

```
ghc> GHC error in desugarer lookup in Data.IntSet.Internal:
ghc>   Failed to load interface for ‘Language.Haskell.TH.Lib.Internal’
ghc>   Perhaps you haven't installed the profiling libraries for package ‘template-haskell’?
ghc>   Use -v (or `:set -v` in ghci) to see a list of the files searched for.
ghc> ghc-stage1: panic! (the 'impossible' happened)
ghc>   GHC version 9.4.1:
ghc> 	initDs
ghc> 
ghc> Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
ghc> 
ghc> make[1]: *** [libraries/containers/containers/ghc.mk:4: libraries/containers/containers/dist-install/build/Data/IntSet/Internal.p_o] Error 1
ghc> make[1]: *** Waiting for unfinished jobs....
ghc> GHC error in desugarer lookup in Data.Set.Internal:
ghc>   Failed to load interface for ‘Language.Haskell.TH.Lib.Internal’
ghc>   Perhaps you haven't installed the profiling libraries for package ‘template-haskell’?
ghc>   Use -v (or `:set -v` in ghci) to see a list of the files searched for.
ghc> ghc-stage1: panic! (the 'impossible' happened)
ghc>   GHC version 9.4.1:
ghc> 	initDs
ghc> 
ghc> Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
ghc> 
ghc> make[1]: *** [libraries/containers/containers/ghc.mk:4: libraries/containers/containers/dist-install/build/Data/Set/Internal.p_o] Error 1
ghc> GHC error in desugarer lookup in Data.Sequence.Internal:
ghc>   Failed to load interface for ‘Language.Haskell.TH.Lib.Internal’
ghc>   Perhaps you haven't installed the profiling libraries for package ‘template-haskell’?
ghc>   Use -v (or `:set -v` in ghci) to see a list of the files searched for.
ghc> ghc-stage1: panic! (the 'impossible' happened)
ghc>   GHC version 9.4.1:
ghc> 	initDs
ghc> 
ghc> Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
ghc> 
ghc> make[1]: *** [libraries/containers/containers/ghc.mk:4: libraries/containers/containers/dist-install/build/Data/Sequence/Internal.p_o] Error 1
ghc> make: *** [Makefile:128: all] Error 2
error: builder for '/nix/store/gp2536ki3xk4hm0v2v1ry7x3w9lg1rn7-ghc-9.4.1.drv' failed with exit code 2;
       last 10 log lines:
       >   Perhaps you haven't installed the profiling libraries for package ‘template-haskell’?
       >   Use -v (or `:set -v` in ghci) to see a list of the files searched for.
       > ghc-stage1: panic! (the 'impossible' happened)
       >   GHC version 9.4.1:
       > 	initDs
       >
       > Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
       >
       > make[1]: *** [libraries/containers/containers/ghc.mk:4: libraries/containers/containers/dist-install/build/Data/Sequence/Internal.p_o] Error 1
       > make: *** [Makefile:128: all] Error 2
       For full logs, run 'nix log /nix/store/gp2536ki3xk4hm0v2v1ry7x3w9lg1rn7-ghc-9.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/mdxpgzhravp5smkzm74kihbbp80zx4m5-hscolour-1.24.4.drv' failed to build
┏━ Dependency Graph:
┃ ┌─ ⏳︎︎︎ hscolour-1.24.4 waiting for 1 failed
┃ ├─ ⚠︎ ghc-9.4.1 failed with exit code 2 after ⏱︎ 10m4s in buildPhase
┃ ⏳︎︎︎ hscolour-1.24.4
┣━━━ Builds          
┗━ ∑ ▶︎ 0 │ ✔︎ 0 │ ⏳︎︎︎ 2 │ ⚠︎ Exited after 1 build failures at 00:58:19 after 10m10s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185739
base-commit: d8bddf35281fc7b9efffeece0f6530b99bcf61bd
