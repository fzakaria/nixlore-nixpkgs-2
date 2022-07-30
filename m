From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] kmymoney: access python3Packages through python3.pkgs
Date: Sat, 30 Jul 2022 14:33:48 +0000
Message-ID: <183973.patch.1234550f536a@nixpkgs.nixlore.dev>
In-Reply-To: <183973@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973/commits/1234550f536a6f72069004b1cceb80fde3d8ffdc
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and eliminate it from the function arguments

(Apply suggestions from code review)

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/office/kmymoney/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index 6ece2094ab46..4ab433e279af 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -12,7 +12,6 @@
 , qtbase, xvfb-run
 
 , python3
-, python3Packages
 }:
 
 stdenv.mkDerivation rec {
@@ -29,7 +28,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     doxygen extra-cmake-modules graphviz kdoctools
-    python3Packages.wrapPython wrapQtAppsHook autoPatchelfHook
+    python3.pkgs.wrapPython wrapQtAppsHook autoPatchelfHook
   ];
 
   buildInputs = [
@@ -40,10 +39,10 @@ stdenv.mkDerivation rec {
 
     # Put it into buildInputs so that CMake can find it, even though we patch
     # it into the interface later.
-    python3Packages.woob
+    python3.pkgs.woob
   ];
 
-  woobPythonPath = [ python3Packages.woob ];
+  woobPythonPath = [ python3.pkgs.woob ];
 
   postPatch = ''
     buildPythonPath "$woobPythonPath"
