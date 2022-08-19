From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: 12.1.0 -> 12.2.0
Date: Fri, 19 Aug 2022 09:58:39 +0000
Message-ID: <187418.c1220487105@nixpkgs.nixlore.dev>
In-Reply-To: <187418@nixpkgs.nixlore.dev>
References: <187418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187418#issuecomment-1220487105
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [x]  check conflicts with [gcc12: apply working patch for darwin-aarch64 #186469](https://github.com/NixOS/nixpkgs/pull/186469)

I think it does:

```diff
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -66,7 +66,7 @@ let majorVersion = "12";
         ../gnat-cflags-11.patch
         ../gcc-12-gfortran-driving.patch
         ../ppc-musl.patch
-      ] ++ optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {
+      ] ++ optional true (fetchpatch {
         url = "https://github.com/Homebrew/formula-patches/raw/76677f2b/gcc/gcc-12.1.0-arm.diff";
         sha256 = "sha256-IcCYHSCAElJqTAZELJnRRWo0/SlkgQzSvoMjYr3pgD0=";
       })
```

```
$ nix build --no-link -f. gcc12 -L
...
gcc> applying patch /nix/store/3qqvx0c72pav14n6f7niw7ppbapj8nk1-gcc-12.1.0-arm.diff
...
gcc> 1 out of 6 hunks FAILED -- saving rejects to file gcc/config/aarch64/aarch64-builtins.cc.rej
gcc> 3 out of 11 hunks FAILED -- saving rejects to file gcc/config/darwin.h.rej

```
