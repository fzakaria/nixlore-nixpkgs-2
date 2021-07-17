From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/99] Revert "zig: add upstream patch to allow glibc 2.33 builds"
Date: Sat, 17 Jul 2021 05:40:38 +0000
Message-ID: <130425.patch.b8130cbd64a3@nixpkgs.nixlore.dev>
In-Reply-To: <130425@nixpkgs.nixlore.dev>
References: <130425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130425/commits/b8130cbd64a3c1107a4bc9a5499564a13a644885
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c1d014a975d58112ca678745eb3af5e1206fe1ea.
The patch was included in 0.8.0 and now was failing to apply.
---
 pkgs/development/compilers/zig/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index 9a01373cf2b2..60ca574f1ccb 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -4,7 +4,6 @@
 , llvmPackages
 , libxml2
 , zlib
-, fetchpatch
 }:
 
 let
@@ -21,14 +20,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-bILjcKX8jPl2n1HRYvYRb7jJkobwqmSJ+hHXSn9n2ag=";
   };
 
-  patches = [
-    # glibc 2.33 support
-    (fetchpatch {
-      url = "https://github.com/ziglang/zig/commit/0fee4b55a8c58791238efe6bf2da5ce3435a5cc1.patch";
-      sha256 = "sha256-waVtolUlmGrfiRk4tWsSOij5MfUc+g57DatC6GtSx6c=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     llvmPackages.llvm.dev
