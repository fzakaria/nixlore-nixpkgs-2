From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boomerang: Add cstdint include needed with GCC10
Date: Thu, 13 May 2021 22:24:08 +0000
Message-ID: <122909.patch.060fb3b67260@nixpkgs.nixlore.dev>
In-Reply-To: <122909@nixpkgs.nixlore.dev>
References: <122909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122909/commits/060fb3b67260f0c87a7f8a64872cdb7e4250fc04
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include cstdint as needed with GCC10. This follows an upstream patch
for the same issue that is not yet part of a release.

https://github.com/BoomerangDecompiler/boomerang/commit/3342b0eac6b7617d9913226c06c1470820593e74
---
 pkgs/development/tools/boomerang/cstdint.patch | 12 ++++++++++++
 pkgs/development/tools/boomerang/default.nix   |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/tools/boomerang/cstdint.patch

diff --git a/pkgs/development/tools/boomerang/cstdint.patch b/pkgs/development/tools/boomerang/cstdint.patch
new file mode 100644
index 000000000000..69e35261b4c8
--- /dev/null
+++ b/pkgs/development/tools/boomerang/cstdint.patch
@@ -0,0 +1,12 @@
+diff --git a/src/boomerang-plugins/codegen/c/ControlFlowAnalyzer.h b/src/boomerang-plugins/codegen/c/ControlFlowAnalyzer.h
+index 011b9c9..40c343a 100644
+--- a/src/boomerang-plugins/codegen/c/ControlFlowAnalyzer.h
++++ b/src/boomerang-plugins/codegen/c/ControlFlowAnalyzer.h
+@@ -10,6 +10,7 @@
+ #pragma once
+ 
+ 
++#include <cstdint>
+ #include <unordered_map>
+ #include <vector>
+ 
diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
index 4ac9159520fb..eb5ae33f9197 100644
--- a/pkgs/development/tools/boomerang/default.nix
+++ b/pkgs/development/tools/boomerang/default.nix
@@ -3,6 +3,9 @@
 mkDerivation rec {
   pname = "boomerang";
   version = "0.5.2";
+  # NOTE: When bumping version beyond 0.5.2, you likely need to remove
+  #       the cstdint.patch below. The patch does a fix that has already
+  #       been done upstream but is not yet part of a release
 
   src = fetchFromGitHub {
     owner = "BoomerangDecompiler";
@@ -13,6 +16,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [ cmake bison flex ];
   buildInputs = [ qtbase capstone ];
+  patches = [ ./cstdint.patch ];
 
   meta = with lib; {
     homepage = "https://github.com/BoomerangDecompiler/boomerang";
