From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: lib{gmp,mpc,mpfr,isl}-stage3: isPower64 -> no -fstack-protector
Date: Mon, 18 Jul 2022 09:12:53 +0000
Message-ID: <181802.c1186957124@nixpkgs.nixlore.dev>
In-Reply-To: <181802@nixpkgs.nixlore.dev>
References: <181802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186957124
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following hack allows building working `powerpc64le.bootstrapFiles`:

```diff
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -113,6 +113,8 @@ let
     ++ lib.optional (libelf != null) "--with-libelf=${libelf}"
     ++ lib.optional (!(crossMingw && crossStageStatic))
       "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
+    ++ lib.optional (!(crossMingw && crossStageStatic) && buildPlatform != hostPlatform)
+      "--with-sysroot=/"

     # Basic configuration
     ++ [
```

I suspect it might be a bit incorrect for some cases. I'll spend some time to understand the difference in `nixpkgs`'s assumptions around use of "native" headers for 3 cases: `noLibc` (bare metal, pre-libc), `build == host != target` (cross-compiler), `build != host == target` (cross-build a compiler). And will check if plain cross-compilers work as expected on `nixpkgs`.
