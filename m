From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apitrace: 7.1-572-g26966134 -> 11.0
Date: Thu, 17 Mar 2022 13:57:17 +0000
Message-ID: <164600.patch.d11ec97d34d0@nixpkgs.nixlore.dev>
In-Reply-To: <164600@nixpkgs.nixlore.dev>
References: <164600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164600/commits/d11ec97d34d03a2e57de9a0bbde9ff5635bb3975
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apitrace/apitrace/releases/tag/10.0
---
 .../graphics/apitrace/default.nix             | 49 ++++++++++++++++---
 1 file changed, 41 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
index f842cf6f5c4b..0fa1256f5f0c 100644
--- a/pkgs/applications/graphics/apitrace/default.nix
+++ b/pkgs/applications/graphics/apitrace/default.nix
@@ -1,28 +1,61 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libX11, procps, python2, libdwarf, qtbase, qtwebkit, wrapQtAppsHook, libglvnd }:
+{ lib, stdenv
+, fetchFromGitHub
+, wrapQtAppsHook
+, brotli
+, cmake
+, gtest
+, libX11
+, libdwarf
+, libglvnd
+, libpng
+, pkg-config
+, procps
+, python3Packages
+, qtbase
+, qtwebkit
+, zlib
+}:
 
 stdenv.mkDerivation rec {
   pname = "apitrace";
-  version = "7.1-572-g${builtins.substring 0 8 src.rev}";
+  version = "11.0";
 
   src = fetchFromGitHub {
-    sha256 = "11bwb0l8cr1bf9bj1s6cbmi77d5fy4qrphj9cgmcd8jpa862anp5";
-    rev = "26966134f15d28f6b4a9a0a560017b3ba36d60bf";
-    repo = "apitrace";
     owner = "apitrace";
+    repo = pname;
+    rev = version;
+    hash = "sha256-90Dx1gk2uqXUDHaaaQFMLHB9NAM2yBruGX1AD9OStVA=";
+    fetchSubmodules = true;
   };
 
   # LD_PRELOAD wrappers need to be statically linked to work against all kinds
   # of games -- so it's fine to use e.g. bundled snappy.
-  buildInputs = [ libX11 procps python2 libdwarf qtbase qtwebkit ];
+  buildInputs = [
+    brotli.dev
+    brotli.lib
+    gtest
+    libX11
+    libdwarf
+    libpng
+    procps
+    python3Packages.pillow
+    python3Packages.python
+    qtbase
+    qtwebkit
+    zlib
+  ];
 
-  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+  ];
 
   # Don't automatically wrap all binaries, I prefer to explicitly only wrap
   # `qapitrace`.
   dontWrapQtApps = true;
 
   postFixup = ''
-
     # Since https://github.com/NixOS/nixpkgs/pull/60985, we add `/run-opengl-driver[-32]`
     # to the `RUNPATH` of dispatcher libraries `dlopen()` ing OpenGL drivers.
     # `RUNPATH` doesn't propagate throughout the whole application, but only
