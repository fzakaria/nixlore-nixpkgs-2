From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boomerang: Replace inline patch with fetchpatch
Date: Thu, 13 May 2021 22:24:09 +0000
Message-ID: <122909.patch.92ac079673e7@nixpkgs.nixlore.dev>
In-Reply-To: <122909@nixpkgs.nixlore.dev>
References: <122909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122909/commits/92ac079673e7ec0749062b4c93c64b56d64828ea
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/boomerang/cstdint.patch | 12 ------------
 pkgs/development/tools/boomerang/default.nix   | 10 ++++++++--
 2 files changed, 8 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/development/tools/boomerang/cstdint.patch

diff --git a/pkgs/development/tools/boomerang/cstdint.patch b/pkgs/development/tools/boomerang/cstdint.patch
deleted file mode 100644
index 69e35261b4c8..000000000000
--- a/pkgs/development/tools/boomerang/cstdint.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/boomerang-plugins/codegen/c/ControlFlowAnalyzer.h b/src/boomerang-plugins/codegen/c/ControlFlowAnalyzer.h
-index 011b9c9..40c343a 100644
---- a/src/boomerang-plugins/codegen/c/ControlFlowAnalyzer.h
-+++ b/src/boomerang-plugins/codegen/c/ControlFlowAnalyzer.h
-@@ -10,6 +10,7 @@
- #pragma once
- 
- 
-+#include <cstdint>
- #include <unordered_map>
- #include <vector>
- 
diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
index eb5ae33f9197..b37ab9a2d3f9 100644
--- a/pkgs/development/tools/boomerang/default.nix
+++ b/pkgs/development/tools/boomerang/default.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, fetchFromGitHub, cmake, qtbase, capstone, bison, flex }:
+{ mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, qtbase, capstone, bison, flex }:
 
 mkDerivation rec {
   pname = "boomerang";
@@ -16,7 +16,13 @@ mkDerivation rec {
 
   nativeBuildInputs = [ cmake bison flex ];
   buildInputs = [ qtbase capstone ];
-  patches = [ ./cstdint.patch ];
+  patches = [
+    (fetchpatch {
+      name = "include-missing-cstdint.patch";
+      url = "https://github.com/BoomerangDecompiler/boomerang/commit/3342b0eac6b7617d9913226c06c1470820593e74.patch";
+      sha256 = "sha256-941IydcV3mqj7AWvXTM6GePW5VgawEcL0wrBCXqeWvc=";
+    })
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/BoomerangDecompiler/boomerang";
