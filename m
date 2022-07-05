From: "Sage Hane" <sage@sagehane.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raylib: Add `waylandSupport` option
Date: Tue, 05 Jul 2022 22:36:48 +0000
Message-ID: <180287.patch.e294c98f0f67@nixpkgs.nixlore.dev>
In-Reply-To: <180287@nixpkgs.nixlore.dev>
References: <180287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180287/commits/e294c98f0f6742a40157fc1fbdbed3c0a70c683a
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/raylib/default.nix | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
index 3843cea9d98d..c2745409a2f8 100644
--- a/pkgs/development/libraries/raylib/default.nix
+++ b/pkgs/development/libraries/raylib/default.nix
@@ -4,7 +4,8 @@
   alsaSupport ? stdenv.hostPlatform.isLinux, alsa-lib,
   pulseSupport ? stdenv.hostPlatform.isLinux, libpulseaudio,
   sharedLib ? true,
-  includeEverything ? true
+  includeEverything ? true,
+  waylandSupport ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -19,17 +20,24 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    mesa libGLU glfw libX11 libXi libXcursor libXrandr libXinerama
-  ] ++ lib.optional alsaSupport alsa-lib
-    ++ lib.optional pulseSupport libpulseaudio;
+  buildInputs =
+    if waylandSupport
+    then [ ]
+    else [ libX11 libXi libXcursor libXrandr libXinerama ]
+      ++ [
+      (glfw.override { inherit waylandSupport; })
+      mesa libGLU
+    ]
+      ++ lib.optional alsaSupport alsa-lib
+      ++ lib.optional pulseSupport libpulseaudio;
 
   # https://github.com/raysan5/raylib/wiki/CMake-Build-Options
   cmakeFlags = [
     "-DUSE_EXTERNAL_GLFW=ON"
     "-DBUILD_EXAMPLES=OFF"
   ] ++ lib.optional includeEverything "-DINCLUDE_EVERYTHING=ON"
-    ++ lib.optional sharedLib "-DBUILD_SHARED_LIBS=ON";
+    ++ lib.optional sharedLib "-DBUILD_SHARED_LIBS=ON"
+    ++ lib.optional waylandSupport "-DUSE_WAYLAND=ON";
 
   # fix libasound.so/libpulse.so not being found
   preFixup = ''
