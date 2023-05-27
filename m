From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3.pkgs.pyopengl: do not use pkgs
Date: Sat, 27 May 2023 20:16:03 +0000
Message-ID: <234491.patch.8b116a1fe8e3@nixpkgs.nixlore.dev>
In-Reply-To: <234491@nixpkgs.nixlore.dev>
References: <234491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234491/commits/8b116a1fe8e302c8a966d7143f00f8ac90ef9b04
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afaik this breaks splicing, and is not good practise
---
 .../python-modules/pyopengl/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index ecc0e307e7f3..66f2bada16e2 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -1,8 +1,10 @@
 { lib, stdenv
 , buildPythonPackage
 , fetchPypi
-, pkgs
 , pillow
+, libGL
+, libGLU
+, freeglut
 }:
 
 buildPythonPackage rec {
@@ -22,12 +24,12 @@ buildPythonPackage rec {
     # Theses lines are patching the name of dynamic libraries
     # so pyopengl can find them at runtime.
     substituteInPlace OpenGL/platform/glx.py \
-      --replace "'GL'" "'${pkgs.libGL}/lib/libGL${ext}'" \
-      --replace "'GLU'" "'${pkgs.libGLU}/lib/libGLU${ext}'" \
-      --replace "'glut'" "'${pkgs.freeglut}/lib/libglut${ext}'"
+      --replace "'GL'" "'${libGL}/lib/libGL${ext}'" \
+      --replace "'GLU'" "'${libGLU}/lib/libGLU${ext}'" \
+      --replace "'glut'" "'${freeglut}/lib/libglut${ext}'"
     substituteInPlace OpenGL/platform/darwin.py \
-      --replace "'OpenGL'" "'${pkgs.libGL}/lib/libGL${ext}'" \
-      --replace "'GLUT'" "'${pkgs.freeglut}/lib/libglut${ext}'"
+      --replace "'OpenGL'" "'${libGL}/lib/libGL${ext}'" \
+      --replace "'GLUT'" "'${freeglut}/lib/libglut${ext}'"
 
     # https://github.com/NixOS/nixpkgs/issues/76822
     # pyopengl introduced a new "robust" way of loading libraries in 3.1.4.
