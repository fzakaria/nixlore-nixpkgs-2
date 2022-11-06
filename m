From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: 3.11.39 -> 3.11.48
Date: Sun, 06 Nov 2022 19:19:12 +0000
Message-ID: <199886.patch.1815316d6297@nixpkgs.nixlore.dev>
In-Reply-To: <199886@nixpkgs.nixlore.dev>
References: <199886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199886/commits/1815316d6297b110fe806c090ef8c25b038c958d
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wayland: 1.20.0 -> 1.21.0
---
 .../window-managers/gamescope/default.nix     |  6 +++--
 pkgs/development/libraries/stb/default.nix    | 23 +++++++++++++++++--
 .../development/libraries/wayland/default.nix | 14 +++--------
 3 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
index f7d2f4cf2084..277739e922ef 100644
--- a/pkgs/applications/window-managers/gamescope/default.nix
+++ b/pkgs/applications/window-managers/gamescope/default.nix
@@ -23,10 +23,11 @@
 , libliftoff
 , lib
 , makeBinaryWrapper
+, cmake
 }:
 let
   pname = "gamescope";
-  version = "3.11.39";
+  version = "3.11.48";
 in
 stdenv.mkDerivation {
   inherit pname version;
@@ -35,7 +36,7 @@ stdenv.mkDerivation {
     owner = "Plagman";
     repo = "gamescope";
     rev = "refs/tags/${version}";
-    hash = "sha256-MpJczFZk0syt/CMwAhA7H+01G8E4syFsJGnzD/RneQQ=";
+    hash = "sha256-/a0fW0NVIrg9tuK+mg+D+IOcq3rJJxKdFwspM1ZRR9M=";
   };
 
   patches = [ ./use-pkgconfig.patch ];
@@ -45,6 +46,7 @@ stdenv.mkDerivation {
     pkg-config
     ninja
     makeBinaryWrapper
+    cmake
   ];
 
   buildInputs = [
diff --git a/pkgs/development/libraries/stb/default.nix b/pkgs/development/libraries/stb/default.nix
index 22a97d890e56..1825bbc80a62 100644
--- a/pkgs/development/libraries/stb/default.nix
+++ b/pkgs/development/libraries/stb/default.nix
@@ -1,5 +1,8 @@
-{ lib, stdenv, fetchFromGitHub }:
-
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
 stdenv.mkDerivation {
   pname = "stb";
   version = "unstable-2021-09-10";
@@ -14,8 +17,24 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/include/stb
     cp *.h $out/include/stb/
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/pkgconfig
+
+    cat << EOF > $out/lib/pkgconfig/stb.pc
+    prefix=$out
+    includedir=$out/include
+
+    Cflags: -I$out/include/stb
+    Description: Single-file public domain libraries for C/C++
+    Name: stb
+    Version: 1
+    EOF
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index ee897d64142c..c9d0a7ad3b7c 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch
 , substituteAll
 , meson
 , pkg-config
@@ -30,20 +29,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "wayland";
-  version = "1.20.0";
+  version = "1.21.0";
 
   src = fetchurl {
-    url = "https://wayland.freedesktop.org/releases/${pname}-${version}.tar.xz";
-    sha256 = "09c7rpbwavjg4y16mrfa57gk5ix6rnzpvlnv1wp7fnbh9hak985q";
+    url = "https://gitlab.freedesktop.org/wayland/wayland/-/releases/${version}/downloads/${pname}-${version}.tar.xz";
+    sha256 = "1b0ixya9bfw5c9jx8mzlr7yqnlyvd3jv5z8wln9scdv8q5zlvikd";
   };
 
-  patches = [
-    (substituteAll {
-      src = ./0001-add-placeholder-for-nm.patch;
-      nm = "${stdenv.cc.targetPrefix}nm";
-    })
-  ];
-
   postPatch = lib.optionalString withDocumentation ''
     patchShebangs doc/doxygen/gen-doxygen.py
   '' + lib.optionalString stdenv.hostPlatform.isStatic ''
