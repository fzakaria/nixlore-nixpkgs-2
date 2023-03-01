From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 06:41:37 +0000
Message-ID: <217585.rc1121222901@nixpkgs.nixlore.dev>
In-Reply-To: <217585.patch.cc541cb750a3@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.patch.cc541cb750a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121222901
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,91 +1,53 @@
> [...]
> -    runHook postInstall
> -  '';
> +  # Fix build with modern gcc
> +  # In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=stringop-overflow" ] ++
> +    # Workaround for gcc-12 ICE when using -O3
> +    # https://gcc.gnu.org/PR108854
> +    lib.optionalString (stdenv.cc.isGNU && stdenv.isx86_32) [ "-O2" ];

This is a bit incorrect syntax:
```
$ nix build --no-link -f. tbb_2021_8
error: value is a string while a list was expected

       at pkgs/development/libraries/tbb/default.nix:41:24:

           40|   # In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
           41|   NIX_CFLAGS_COMPILE = [ "-Wno-error=stringop-overflow" ] ++
             |                        ^
           42|     # Workaround for gcc-12 ICE when using -O3
```
You need something like:
```diff
--- a/pkgs/development/libraries/tbb/default.nix
+++ b/pkgs/development/libraries/tbb/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = [ "-Wno-error=stringop-overflow" ] ++
     # Workaround for gcc-12 ICE when using -O3
     # https://gcc.gnu.org/PR108854
-    lib.optionalString (stdenv.cc.isGNU && stdenv.isx86_32) [ "-O2" ];
+    lib.optionals (stdenv.cc.isGNU && stdenv.isx86_32) [ "-O2" ];

   # Disable failing test on musl
   # test/conformance/conformance_resumable_tasks.cpp:37:24: error: ‘suspend’ is not a member of ‘tbb::v1::task’; did you mean ‘tbb::detail::r1::suspend’?
```
