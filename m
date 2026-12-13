From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dlib: pass cmake flags through CMAKE_ARGS
Date: Sun, 13 Dec 2026 05:30:24 +0000
Message-ID: <601698.patch.bd7be355743f@nixpkgs.nixlore.dev>
In-Reply-To: <601698@nixpkgs.nixlore.dev>
References: <601698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601698/commits/bd7be355743f91ccbd91d0f5ef7bb927b2c9640b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dlib/default.nix            | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dlib/default.nix b/pkgs/development/python-modules/dlib/default.nix
index c71bda7617fe..f9684404aaf9 100644
--- a/pkgs/development/python-modules/dlib/default.nix
+++ b/pkgs/development/python-modules/dlib/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildPythonPackage,
   cmake,
   dlib,
@@ -13,7 +14,6 @@ buildPythonPackage.override { inherit (dlib) stdenv; } {
     src
     nativeBuildInputs
     buildInputs
-    cmakeFlags
     passthru
     meta
     ;
@@ -26,15 +26,17 @@ buildPythonPackage.override { inherit (dlib) stdenv; } {
     setuptools
   ];
 
-  # Pass CMake flags through to the build script
-  preConfigure = ''
-    for flag in $cmakeFlags; do
-      if [[ "$flag" == -D* ]]; then
-        setupPyBuildFlags+=" --set ''${flag#-D}"
-      fi
-    done
+  # setup.py only forwards DLIB_* environment variables to CMake and rejects
+  # its own --set option, so make it read the flags from CMAKE_ARGS
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "cmake_args += cmake_extra_options" \
+        "cmake_args += cmake_extra_options + os.environ.get('CMAKE_ARGS', ' ').split()"
   '';
 
+  env.CMAKE_ARGS = toString dlib.cmakeFlags;
+
   dontUseCmakeConfigure = true;
 
   nativeCheckInputs = [
