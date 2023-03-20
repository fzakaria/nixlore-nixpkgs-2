From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] natron: cleanup
Date: Mon, 20 Mar 2023 02:15:17 +0000
Message-ID: <222125.patch.15bce5c2049d@nixpkgs.nixlore.dev>
In-Reply-To: <222125@nixpkgs.nixlore.dev>
References: <222125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222125/commits/15bce5c2049dd2f19fcb4fc9d80196f81d46af2c
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/natron/default.nix | 17 +++++++++--------
 pkgs/top-level/all-packages.nix            |  2 +-
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
index cf7466dd0003..d5c603998f3d 100644
--- a/pkgs/applications/video/natron/default.nix
+++ b/pkgs/applications/video/natron/default.nix
@@ -1,9 +1,9 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, qt5
 , cmake
 , pkg-config
+, wrapQtAppsHook
 , boost
 , cairo
 , ceres-solver
@@ -12,7 +12,6 @@
 , glog
 , libXdmcp
 , python3
-, python3Packages
 , wayland
 }:
 
@@ -23,10 +22,10 @@ let
     owner = "NatronGitHub";
     repo = "OpenColorIO-Configs";
     rev = "Natron-v${minorVersion}";
-    sha256 = "sha256-TD7Uge9kKbFxOmOCn+TSQovnKTmFS3uERTu5lmZFHbc=";
+    hash = "sha256-TD7Uge9kKbFxOmOCn+TSQovnKTmFS3uERTu5lmZFHbc=";
   };
 in
-qt5.mkDerivation {
+stdenv.mkDerivation {
   inherit version;
   pname = "natron";
 
@@ -35,7 +34,7 @@ qt5.mkDerivation {
     repo = "Natron";
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "sha256-dgScbfyulZPlrngqSw7xwipldoRd8uFO8VP9mlJyhQ8=";
+    hash = "sha256-dgScbfyulZPlrngqSw7xwipldoRd8uFO8VP9mlJyhQ8=";
   };
 
   cmakeFlags = [ "-DNATRON_SYSTEM_LIBS=ON" ];
@@ -43,6 +42,7 @@ qt5.mkDerivation {
   nativeBuildInputs = [
     cmake
     pkg-config
+    wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -50,8 +50,8 @@ qt5.mkDerivation {
     expat
     cairo
     python3
-    python3Packages.pyside2
-    python3Packages.shiboken2
+    python3.pkgs.pyside2
+    python3.pkgs.shiboken2
     extra-cmake-modules
     wayland
     glog
@@ -66,7 +66,7 @@ qt5.mkDerivation {
 
   postFixup = ''
     wrapProgram $out/bin/Natron \
-      --prefix PYTHONPATH : "${python3Packages.makePythonPath [ python3Packages.qtpy python3Packages.pyside2 ]}" \
+      --prefix PYTHONPATH : "${python3.pkgs.makePythonPath [ python3.pkgs.qtpy python3.pkgs.pyside2 ]}" \
       --set-default OCIO "$out/share/OpenColorIO-Configs/blender/config.ocio"
   '';
 
@@ -80,5 +80,6 @@ qt5.mkDerivation {
     license = lib.licenses.gpl2;
     maintainers = [ maintainers.puffnfresh ];
     platforms = platforms.linux;
+    broken = stdenv.isLinux && stdenv.isAarch64;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97cce6b9e67c..b1750f1a2fc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31994,7 +31994,7 @@ with pkgs;
 
   neomutt = callPackage ../applications/networking/mailreaders/neomutt { };
 
-  natron = qt5.callPackage ../applications/video/natron { };
+  natron = libsForQt5.callPackage ../applications/video/natron { };
 
   natural-docs = callPackage ../applications/misc/natural-docs { };
 
