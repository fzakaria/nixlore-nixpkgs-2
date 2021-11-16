From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextpnr: use same python for everything, remove optional (), don't break patches, minor formatting, remove ? null from darwin framework
Date: Tue, 16 Nov 2021 12:41:19 +0000
Message-ID: <146238.patch.a23ed00307dd@nixpkgs.nixlore.dev>
In-Reply-To: <146238@nixpkgs.nixlore.dev>
References: <146238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146238/commits/a23ed00307dd76c5630f03d22683b8e766d3e409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/nextpnr/default.nix | 49 +++++++++----------
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 27 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index 07d301187a8e..7bc040eb9a1b 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenv, fetchFromGitHub, cmake
-, boost, python3, eigen, python3Packages
+, boost, python3, eigen
 , icestorm, trellis
 , llvmPackages
 
 , enableGui ? false
 , wrapQtAppsHook ? null
 , qtbase ? null
-, OpenGL ? null
+, OpenGL
 }:
 
 let
@@ -35,31 +35,30 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "nextpnr";
 
-  nativeBuildInputs
-     = [ cmake ]
-    ++ (lib.optional enableGui wrapQtAppsHook);
-  buildInputs
-     = [ boostPython python3 eigen python3Packages.apycula ]
-    ++ (lib.optional enableGui qtbase)
-    ++ (lib.optional stdenv.cc.isClang llvmPackages.openmp);
+  nativeBuildInputs = [ cmake ]
+    ++ lib.optional enableGui wrapQtAppsHook;
 
-  cmakeFlags =
-    [ "-DCURRENT_GIT_VERSION=${lib.substring 0 7 (lib.elemAt srcs 0).rev}"
-      "-DARCH=generic;ice40;ecp5;gowin"
-      "-DBUILD_TESTS=ON"
-      "-DICESTORM_INSTALL_PREFIX=${icestorm}"
-      "-DTRELLIS_INSTALL_PREFIX=${trellis}"
-      "-DTRELLIS_LIBDIR=${trellis}/lib/trellis"
-      "-DGOWIN_BBA_EXECUTABLE=${python3Packages.apycula}/bin/gowin_bba"
-      "-DUSE_OPENMP=ON"
-      # warning: high RAM usage
-      "-DSERIALIZE_CHIPDBS=OFF"
-    ]
-    ++ (lib.optional enableGui "-DBUILD_GUI=ON")
-    ++ (lib.optional (enableGui && stdenv.isDarwin)
-        "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks");
+  buildInputs = [ boostPython python3 eigen python3.pkgs.apycula ]
+    ++ lib.optional enableGui qtbase
+    ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
-  patchPhase = with builtins; ''
+  cmakeFlags = [
+    "-DCURRENT_GIT_VERSION=${lib.substring 0 7 (lib.elemAt srcs 0).rev}"
+    "-DARCH=generic;ice40;ecp5;gowin"
+    "-DBUILD_TESTS=ON"
+    "-DICESTORM_INSTALL_PREFIX=${icestorm}"
+    "-DTRELLIS_INSTALL_PREFIX=${trellis}"
+    "-DTRELLIS_LIBDIR=${trellis}/lib/trellis"
+    "-DGOWIN_BBA_EXECUTABLE=${python3.pkgs.apycula}/bin/gowin_bba"
+    "-DUSE_OPENMP=ON"
+    # warning: high RAM usage
+    "-DSERIALIZE_CHIPDBS=OFF"
+  ]
+  ++ lib.optional enableGui "-DBUILD_GUI=ON"
+  ++ lib.optional (enableGui && stdenv.isDarwin)
+      "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks";
+
+  postPatch = with builtins; ''
     # use PyPy for icestorm if enabled
     substituteInPlace ./ice40/CMakeLists.txt \
       --replace ''\'''${PYTHON_EXECUTABLE}' '${icestorm.pythonInterp}'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b19e97f089b..c4403388f878 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12602,7 +12602,9 @@ with pkgs;
 
   neko = callPackage ../development/compilers/neko { };
 
-  nextpnr = callPackage ../development/compilers/nextpnr { };
+  nextpnr = callPackage ../development/compilers/nextpnr {
+    inherit (darwin.apple_sdk.frameworks) OpenGL;
+  };
 
   nextpnrWithGui = libsForQt5.callPackage ../development/compilers/nextpnr {
     enableGui = true;
