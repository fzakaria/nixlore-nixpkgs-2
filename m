From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aaphoto: fix darwin build
Date: Sat, 25 Mar 2023 04:17:34 +0000
Message-ID: <223001.patch.fa208f964f63@nixpkgs.nixlore.dev>
In-Reply-To: <223001@nixpkgs.nixlore.dev>
References: <223001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223001/commits/fa208f964f631eefd4049615bb3ed65f7e986ae3
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the llvm openmp for building.
---
 pkgs/tools/graphics/aaphoto/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/aaphoto/default.nix b/pkgs/tools/graphics/aaphoto/default.nix
index 744985acfd59..6df3ed916613 100644
--- a/pkgs/tools/graphics/aaphoto/default.nix
+++ b/pkgs/tools/graphics/aaphoto/default.nix
@@ -5,6 +5,7 @@
 , libpng
 , libjpeg
 , zlib
+, llvmPackages
 }:
 
 stdenv.mkDerivation rec {
@@ -16,6 +17,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-06koJM7jNVFqVgqg6BmOZ74foqk6yjUIFnwULzPZ4go=";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
   buildInputs = [
     jasper
     libpng
@@ -43,6 +48,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.unix;
-    broken = stdenv.isDarwin; # aaphoto.c:237:10: fatal error: 'omp.h' file not found
   };
 }
