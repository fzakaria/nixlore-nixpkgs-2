From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages doesn't work for hadrian-built GHCs
Date: Thu, 19 Jan 2023 16:52:17 +0000
Message-ID: <211608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211608
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently building a `ghcWithPackages` environment with any hadrian-based GHC (`ghcHEAD` and some GHC bindists built using hadrian, e.g. `pkgsMusl.haskell.packages.ghc924Binary.ghc`) will result in this error message (with different paths of course):

```
rm: cannot remove '/nix/store/ylcbm48pg76k91xiph8sjaink9bpkwfa-ghc-musl-9.7.20221224-with-packages/lib/ghc-9.7.20221224/package.conf.d/package.cache.lock': No such file or directory
```

This is because hadrian-built GHCs have a different layout in the libdir:

```
result/lib/ghc-9.2.4/
result/lib/ghc-9.2.4/bin
result/lib/ghc-9.2.4/lib
result/lib/ghc-9.2.4/lib/bin
result/lib/ghc-9.2.4/lib/html
result/lib/ghc-9.2.4/lib/latex
result/lib/ghc-9.2.4/lib/package.conf.d
result/lib/ghc-9.2.4/lib/x86_64-linux-ghc-9.2.4
```

It used to be:

```
result/lib/ghc-9.2.4/
result/lib/ghc-9.2.4/Cabal-3.6.3.0
result/lib/ghc-9.2.4/array-0.5.4.0
result/lib/ghc-9.2.4/base-4.16.3.0
result/lib/ghc-9.2.4/bin
result/lib/ghc-9.2.4/binary-0.8.9.0
result/lib/ghc-9.2.4/bytestring-0.11.3.1
result/lib/ghc-9.2.4/containers-0.6.5.1
result/lib/ghc-9.2.4/deepseq-1.4.6.1
result/lib/ghc-9.2.4/directory-1.3.6.2
result/lib/ghc-9.2.4/exceptions-0.10.4
result/lib/ghc-9.2.4/filepath-1.4.2.2
result/lib/ghc-9.2.4/ghc-9.2.4
result/lib/ghc-9.2.4/ghc-bignum-1.2
result/lib/ghc-9.2.4/ghc-boot-9.2.4
result/lib/ghc-9.2.4/ghc-boot-th-9.2.4
result/lib/ghc-9.2.4/ghc-compact-0.1.0.0
result/lib/ghc-9.2.4/ghc-heap-9.2.4
result/lib/ghc-9.2.4/ghc-prim-0.8.0
result/lib/ghc-9.2.4/ghci-9.2.4
result/lib/ghc-9.2.4/haskeline-0.8.2
result/lib/ghc-9.2.4/hpc-0.6.1.0
result/lib/ghc-9.2.4/html
result/lib/ghc-9.2.4/include
result/lib/ghc-9.2.4/integer-gmp-1.1
result/lib/ghc-9.2.4/latex
result/lib/ghc-9.2.4/libiserv-9.2.4
result/lib/ghc-9.2.4/mtl-2.2.2
result/lib/ghc-9.2.4/package.conf.d
result/lib/ghc-9.2.4/parsec-3.1.15.0
result/lib/ghc-9.2.4/pretty-1.1.3.6
result/lib/ghc-9.2.4/process-1.6.13.2
result/lib/ghc-9.2.4/rts
result/lib/ghc-9.2.4/stm-2.5.0.2
result/lib/ghc-9.2.4/template-haskell-2.18.0.0
result/lib/ghc-9.2.4/terminfo-0.4.1.5
result/lib/ghc-9.2.4/text-1.2.5.0
result/lib/ghc-9.2.4/time-1.11.1.1
result/lib/ghc-9.2.4/transformers-0.5.6.2
result/lib/ghc-9.2.4/unix-2.7.2.2
result/lib/ghc-9.2.4/xhtml-3000.2.2.1
```

Accounting for this is easy enough, but from a bit of tinkering it seems that simply adjust `libDir` in the `withPackages` wrapper doesn't do the trick (before e.g. `/nix/store/rwraw7nhqvc05wcc1zqrxyaickbrdhnd-ghc-9.2.4/lib/ghc-9.2.4`, after e.g. `/nix/store/j80fx40gr97l5zs05p1d0yrnwh67bgq4-ghc-9.7.20221224/lib/ghc-9.7.20221224/lib` according to `ghc --info`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211608
