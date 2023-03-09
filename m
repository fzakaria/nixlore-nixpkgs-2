From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msgpack: 3.3.0 -> 6.0.0
Date: Thu, 09 Mar 2023 10:30:00 +0000
Message-ID: <220323.patch.18cf5aa782dd@nixpkgs.nixlore.dev>
In-Reply-To: <220323@nixpkgs.nixlore.dev>
References: <220323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220323/commits/18cf5aa782ddbc4760730822617c70a76437241c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/msgpack/msgpack-c/releases/tag/cpp-6.0.0
---
 .../development/libraries/msgpack/default.nix | 40 +++++++++++++++----
 .../development/libraries/msgpack/generic.nix | 23 -----------
 2 files changed, 32 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/libraries/msgpack/generic.nix

diff --git a/pkgs/development/libraries/msgpack/default.nix b/pkgs/development/libraries/msgpack/default.nix
index d040eff11a32..f409389b5204 100644
--- a/pkgs/development/libraries/msgpack/default.nix
+++ b/pkgs/development/libraries/msgpack/default.nix
@@ -1,12 +1,36 @@
-{ callPackage, fetchFromGitHub, ... } @ args:
+{ lib
+, stdenv
+, boost
+, cmake
+, fetchFromGitHub
+}:
 
-callPackage ./generic.nix (args // rec {
-  version = "3.3.0";
+stdenv.mkDerivation rec {
+  pname = "msgpack";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
-    owner  = "msgpack";
-    repo   = "msgpack-c";
-    rev    = "cpp-${version}";
-    sha256 = "02dxgzxlwn8g9ca2j4m0rjvdq1k2iciy6ickj615daz5w8pcjajd";
+    owner = "msgpack";
+    repo = "msgpack-c";
+    rev = "refs/tags/cpp-${version}";
+    hash = "sha256-p0eLd0fHhsgnRomubYadumMNiC2itdePJC9B55m49LI=";
   };
-})
+
+  nativeBuildInputs = [
+    boost
+    cmake
+  ];
+
+  cmakeFlags = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-DMSGPACK_BUILD_EXAMPLES=OFF"
+  ];
+
+  meta = with lib; {
+    description = "MessagePack implementation for C and C++";
+    homepage = "https://msgpack.org";
+    changelog = "https://github.com/msgpack/msgpack-c/releases/tag/cpp-${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ redbaron ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/msgpack/generic.nix b/pkgs/development/libraries/msgpack/generic.nix
deleted file mode 100644
index a784bc026361..000000000000
--- a/pkgs/development/libraries/msgpack/generic.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, stdenv, cmake
-, version, src, patches ? [ ]
-, ...
-}:
-
-stdenv.mkDerivation {
-  pname = "msgpack";
-  inherit version;
-
-  inherit src patches;
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "-DMSGPACK_BUILD_EXAMPLES=OFF";
-
-  meta = with lib; {
-    description = "MessagePack implementation for C and C++";
-    homepage    = "https://msgpack.org";
-    license     = licenses.asl20;
-    maintainers = with maintainers; [ redbaron ];
-    platforms   = platforms.all;
-  };
-}
