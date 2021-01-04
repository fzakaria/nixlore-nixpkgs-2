From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] properties-cpp: Simplify derivation
Date: Mon, 04 Jan 2021 02:49:18 +0000
Message-ID: <108366.patch.5dc8a294995f@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/5dc8a294995fbb44666621b05fd850b510edb2ab
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/properties-cpp/default.nix      | 32 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  4 ++-
 2 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/properties-cpp/default.nix b/pkgs/development/libraries/properties-cpp/default.nix
index 54fea18fd17e..c485f83438b9 100644
--- a/pkgs/development/libraries/properties-cpp/default.nix
+++ b/pkgs/development/libraries/properties-cpp/default.nix
@@ -1,30 +1,24 @@
-{ stdenv
-, fetchurl
-, cmake
-, pkg-config
-, gtest
-, doxygen
-, graphviz
-, lcov
+{ stdenv, fetchFromGitHub
+, cmake, cmake-extras
 }:
 
 stdenv.mkDerivation rec {
-  pname = "properties-cpp";
-  version = "0.0.1";
+  pname = "properties-cpp-unstable";
+  version = "2014-07-30";
 
-  src = let srcver = "${version}+14.10.20140730"; in
-    fetchurl {
-      url = "https://launchpad.net/ubuntu/+archive/primary/+files/${pname}_${srcver}.orig.tar.gz";
-      sha256 = "08vjyv7ibn6jh2ikj5v48kjpr3n6hlkp9qlvdn8r0vpiwzah0m2w";
-    };
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "properties-cpp";
+    rev = "20742e41f883161534218191b593b32318f838af";
+    sha256 = "1dj3imffbl8fqf3nsymcgv92k0h5mp0df4xnxbr6zrjqafi7h89a";
+  };
 
   postPatch = ''
-    sed -i "/add_subdirectory(tests)/d" CMakeLists.txt
+    substituteInPlace tests/CMakeLists.txt \
+      --replace 'find_package(Gtest REQUIRED)' 'find_package(PkgConfig REQUIRED)''\nfind_package(GMock REQUIRED)'
   '';
 
-  nativeBuildInputs = [ cmake pkg-config ];
-
-  buildInputs = [ gtest doxygen graphviz lcov ];
+  nativeBuildInputs = [ cmake cmake-extras ];
 
   meta = with stdenv.lib; {
     homepage = "https://launchpad.net/properties-cpp";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5161fdf25fd1..dea0dc293fb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23815,7 +23815,9 @@ in
     python = python3;
   } // (config.profanity or {}));
 
-  properties-cpp = callPackage ../development/libraries/properties-cpp { };
+  properties-cpp = callPackage ../development/libraries/properties-cpp {
+    inherit (lomiri) cmake-extras;
+  };
 
   protonmail-bridge = callPackage ../applications/networking/protonmail-bridge { };
 
