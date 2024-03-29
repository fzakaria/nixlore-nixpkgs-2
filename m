From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 10:26:23 +0000
Message-ID: <243619.c2027038400@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2027038400
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great. Thanks for doing this! I hope we can use this to get "trusted" bootstrap tarballs for new platforms (riscv64) without waiting for GHCHQ to release bindists.

I have not yet built any of it but looked over some of the changes.

#### Unregisterised riscv64 builds
  This is a pity but of course unavoidable in general for new platforms. I would still like to get newer e.g. >= 9.6 registerised builds working if possible. I think @AlexandreTunstall had some trouble with registerised **cross-compiled** ghcs. Can you comment what exactly went wrong and which versions you tried? In my experience **native** registerised builds for >= 9.6 work out of the box. Also Debian ships with a **native** 9.4.7 registerised build which I believe they got working by [building against llvm 15](https://salsa.debian.org/haskell-team/DHG_packages/-/blob/7e045c97427d5be1f1174c855a887540613df46c/p/ghc/debian/patches/newer-llvm). Might be useful if you do any testing since that is less painful than starting from an unregisterised one. Here is the info of that build:
```
$ ghc --info | egrep -i 'cross|boot|link|llvm|interp|ffi|register|ways'
 ,("C compiler link flags","-fuse-ld=bfd")
 ,("cross compiling","NO")
 ,("target has RTS linker","NO")
 ,("Unregisterised","NO")
 ,("LLVM target","riscv64-unknown-linux")
 ,("LLVM llc command","llc-15")
 ,("LLVM opt command","opt-15")
 ,("LLVM clang command","clang")
 ,("Use interpreter","YES")
 ,("RTS ways","debug thr thr_debug thr_p dyn debug_dyn thr_dyn thr_debug_dyn thr_debug_p debug_p")
 ,("Use LibFFI","YES")
 ,("Booter version","9.4.7")
 ,("Have interpreter","YES")
 ,("Target default backend","LLVM")
```

#### Interpreter in riscv64 hadrian builds
The move to hadrian initially disabled the interpreter on riscv64. This is a bit minor if you just want a compiler to bootstrap. There are two upstream MRs enabling that again:
- https://gitlab.haskell.org/ghc/ghc/-/merge_requests/10714 (merged)
- https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12286 (pending)
