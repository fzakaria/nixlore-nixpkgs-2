From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gcc: convert `if staticCompiler` conditional from bash to Nix
Date: Fri, 16 Jun 2023 09:34:22 +0000
Message-ID: <238069.patch.4bea3fb0ec8b@nixpkgs.nixlore.dev>
In-Reply-To: <238069@nixpkgs.nixlore.dev>
References: <238069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238069/commits/4bea3fb0ec8b2da21333fb7dc6d8ae378d2ca807
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 613a0acd4f86..7150cb47b5a6 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , enableMultilib
+, staticCompiler
 }:
 
 originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs //
@@ -16,11 +17,7 @@ in {
     export NIX_FIXINC_DUMMY="$NIX_BUILD_TOP/dummy"
     mkdir "$NIX_FIXINC_DUMMY"
 
-    if test "$staticCompiler" = "1"; then
-        EXTRA_LDFLAGS="-static"
-    else
-        EXTRA_LDFLAGS="-Wl,-rpath,${builtins.placeholder "lib"}/lib"
-    fi
+    EXTRA_LDFLAGS="${if staticCompiler then "-static" else "-Wl,-rpath,${builtins.placeholder "lib"}/lib"}"
 
     # GCC interprets empty paths as ".", which we don't want.
     if test -z "''${CPATH-}"; then unset CPATH; fi
