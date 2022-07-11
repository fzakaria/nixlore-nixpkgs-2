From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hobbes: unstable-2021-04-28 -> unstable-2022-07-06
Date: Mon, 11 Jul 2022 12:07:39 +0000
Message-ID: <181092.patch.beda63ffa9f0@nixpkgs.nixlore.dev>
In-Reply-To: <181092@nixpkgs.nixlore.dev>
References: <181092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181092/commits/beda63ffa9f0f7167da1bf8acad53788abdeb576
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hobbes/default.nix | 18 ++++++++++++++----
 pkgs/top-level/all-packages.nix           |  4 +++-
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
index 148a1ccae089..aaf978cf056b 100644
--- a/pkgs/development/tools/hobbes/default.nix
+++ b/pkgs/development/tools/hobbes/default.nix
@@ -1,14 +1,23 @@
-{ lib, stdenv, fetchFromGitHub, cmake, llvm_12, ncurses, readline, zlib, libxml2 }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, llvm
+, ncurses
+, readline
+, zlib
+, libxml2
+, python }:
 
 stdenv.mkDerivation {
   pname = "hobbes";
-  version = "unstable-2021-04-28";
+  version = "unstable-2022-07-06";
 
   src = fetchFromGitHub {
     owner = "morgan-stanley";
     repo = "hobbes";
-    rev = "737c7ca63516f6b3dca0e659c3de75d4325472d6";
-    sha256 = "0fjsmz1sbrp6464mrb9ha7p615w2l2pdldsc2ayvcrvxfyi1r4gj";
+    rev = "02eae25c379d756d5a79aabd9bf203053976ebde";
+    sha256 = "sha256-GjblBdXtQrDszX2KFHE5aseUk4g6Jk7zJCkiwhMijlo=";
   };
 
   # TODO: re-enable Python tests once they work on Python 3
@@ -19,6 +28,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     cmake
+    python
   ];
 
   buildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b9c2055deea..3da0b185ba4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -434,7 +434,9 @@ with pkgs;
 
   hwatch = callPackage ../tools/misc/hwatch { };
 
-  hobbes = callPackage ../development/tools/hobbes { stdenv = gcc10StdenvCompat; };
+  hobbes = callPackage ../development/tools/hobbes {
+    stdenv = gcc10StdenvCompat;
+  };
 
   html5validator = python3Packages.callPackage ../applications/misc/html5validator { };
 
