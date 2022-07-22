From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] slop: format
Date: Fri, 22 Jul 2022 20:56:33 +0000
Message-ID: <182506.patch.8e39c63b24a0@nixpkgs.nixlore.dev>
In-Reply-To: <182506@nixpkgs.nixlore.dev>
References: <182506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182506/commits/8e39c63b24a0112f30b126ef9eeb7f53718ce09c
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/slop/default.nix | 36 +++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/slop/default.nix b/pkgs/tools/misc/slop/default.nix
index 69fa8d694541..383bc30a1e81 100644
--- a/pkgs/tools/misc/slop/default.nix
+++ b/pkgs/tools/misc/slop/default.nix
@@ -1,6 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
-, glew, glm, libGLU, libGL, libX11, libXext, libXrender, icu
-, cppcheck
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, glew
+, glm
+, libGLU
+, libGL
+, libX11
+, libXext
+, libXrender
+, icu
 }:
 
 stdenv.mkDerivation rec {
@@ -14,17 +24,27 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-LdBQxw8K8WWSfm4E2QpK4GYTuYvI+FX5gLOouVFSU/U=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ glew glm libGLU libGL libX11 libXext libXrender icu ]
-                ++ lib.optional doCheck cppcheck;
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
-  doCheck = false;
+  buildInputs = [
+    glew
+    glm
+    libGLU
+    libGL
+    libX11
+    libXext
+    libXrender
+    icu
+  ];
 
   meta = with lib; {
     inherit (src.meta) homepage;
     description = "Queries a selection from the user and prints to stdout";
     platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Plus;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ];
   };
 }
