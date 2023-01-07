From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Sat, 07 Jan 2023 16:07:53 +0000
Message-ID: <144747.c1374527610@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1374527610
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tl;DR: I think to get away without patching `nixpkgs` you just need to use unppatched `fetchurl`. Then you can avoid most of bootstrap problems:
```diff
--- replaceStdenv__.nix 2023-01-07 15:58:52.797881651 +0000
+++ replaceStdenv_.nix  2023-01-07 15:58:50.613852468 +0000
@@ -1,90 +1,91 @@
 import ./. {
   config = {
     replaceStdenv = { pkgs }: let
       # Bootstrap a new stdenv that includes our nss_sss in glibc
       glibc = pkgs.glibc.overrideDerivation (old: {
         postInstall = old.postInstall + ''
           ln -s ${pkgs.nss_sss}/lib/*.so.* $out/lib
         '';
       });
       binutils = pkgs.binutils.override {
         libc = glibc;
       };
       gcc = pkgs.gcc.override {
         bintools = binutils;
         libc = glibc;
       };
     in
      builtins.trace "Enabling Custom Stdenv" pkgs.stdenv.override {
       cc = gcc;
       overrides = self: super: {
         inherit glibc binutils gcc;
+        inherit (pkgs) fetchurl;
       };
       allowedRequisites = pkgs.stdenv.allowedRequisites ++
         [ glibc.out glibc.dev glibc.bin binutils pkgs.nss_sss ];
     };
   };
```
That allows me to build `zlib` against patched `glibc`.

More words on why overriding bootstrap packages is hard, especially `glibc`.

In [bootstrap](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L294) it takes us a few `stdenv`s to get new `glibc`:
- `stage2`: build `libidn2` and `libunistring` , and then try hard to mangle out all `glibc` references. Probably not needed to be dealt with.
- `stage3`: build `glibc`
- `stage4`: build `gcc`
- `final`: build `gcc`

Changing `glibc` will indeed require us (as you did) to at least re-wrap `gcc` and `binutils` wrappers. But ideally we would want to rebuild `gcc-unwrapped` / `binutils-unwrapped` if we were to load plugins into `gcc` and `binutils` against patched `glibc`. That's a next level challenge for you :)

Looking at your change in:
```
              autoreconfHook = null;
              texinfo = null;
            }).overrideAttrs (_: {
              preBuild = "touch Makefile.in"; # avoid automake
            });
```
This one is especially worrying: `preBuild = "touch Makefile.in";`. That effectively skips the `coreutils` change at a distance (away from `coreutils/default.nix`). If such a hack is needed needed I would suggest to implement it as a derivation parameter and pass it here (like a `texinfo = null;`). But even better would be to avoid that.

You also have `glibc<->nss_sss` recursion which feels similar to `libidn2<->glibc` one with a caveat that you do have an `nss_sss` reference to `glibc`: `"--with-nscd=${prev.glibc.bin}/sbin/nscd"`.

AFAIU currently `"--with-nscd=${prev.glibc.bin}/sbin/nscd"`. refers to unpatched `glibc`. Is it ok? Would it do the right thing? I think you need an updated `nscd`. `libidn2.bin` does something similar.

Hope that helps a bit.
