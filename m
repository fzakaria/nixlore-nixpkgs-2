From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tracy: various fixes
Date: Mon, 01 Jun 2020 09:22:34 +0000
Message-ID: <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
In-Reply-To: <89292@nixpkgs.nixlore.dev>
References: <89292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89292/commits/59eaa4a590e72de27c35c1b53b060345311f60f8
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tracy/default.nix | 39 +++++++++++++-----------
 pkgs/top-level/all-packages.nix          |  4 ++-
 2 files changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
index aeb843665299..d446511298fa 100644
--- a/pkgs/development/tools/tracy/default.nix
+++ b/pkgs/development/tools/tracy/default.nix
@@ -1,33 +1,36 @@
-{ stdenv, lib, darwin, fetchFromGitHub, tbb, gtk2, glfw, pkgconfig, freetype}:
+{ stdenv, lib, darwin, fetchFromGitHub, tbb, gtk2, glfw, pkgconfig, freetype, Carbon, AppKit }:
+
 stdenv.mkDerivation rec {
   name    = "tracy-${version}";
   version = "0.6.3";
 
+  src = fetchFromGitHub {
+    owner = "wolfpld";
+    repo = "tracy";
+    rev = "v${version}";
+    sha256 = "0pgq8h5gq141zq1k4cgj6cp74kh4zqbp7h4wh29q4grjb04yy06i";
+  };
+
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs =
-    [glfw]
-    ++ lib.optionals stdenv.isDarwin [darwin.apple_sdk.frameworks.Carbon
-                                      darwin.apple_sdk.frameworks.AppKit
-                                      freetype ]
-    ++ lib.optionals stdenv.isLinux [gtk2 tbb];
-
-  CFLAGS = lib.optionalString stdenv.isLinux "-ltbb"
-             + lib.optionalString stdenv.cc.isClang "-faligned-allocation";
+
+  buildInputs = [ glfw ]
+    ++ lib.optionals stdenv.isDarwin [ Carbon AppKit freetype ]
+    ++ lib.optionals stdenv.isLinux [ gtk2 tbb ];
+
+  NIX_CFLAGS_COMPILE = []
+    ++ lib.optional stdenv.isLinux "-ltbb"
+    ++ lib.optional stdenv.cc.isClang "-faligned-allocation";
+
   buildPhase = ''
-    make -C profiler/build/unix/ CFLAGS="$CFLAGS" release
-    make -C import-chrome/build/unix/ CFLAGS="$CFLAGS" release
+    make -j $NIX_BUILD_CORES -C profiler/build/unix release
+    make -j $NIX_BUILD_CORES -C import-chrome/build/unix/ release
   '';
 
   installPhase = ''
     install -D ./profiler/build/unix/Tracy-release $out/bin/Tracy
     install -D ./import-chrome/build/unix/import-chrome-release $out/bin/import-chrome
   '';
-  src = fetchFromGitHub {
-    owner = "wolfpld";
-    repo = "tracy";
-    rev = "v${version}";
-    sha256 = "0pgq8h5gq141zq1k4cgj6cp74kh4zqbp7h4wh29q4grjb04yy06i";
-  };
+
   meta = with stdenv.lib; {
     description = "A real time, nanosecond resolution, remote telemetry frame profiler for games and other applications.";
     homepage = "https://github.com/wolfpld/tracy";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 962d1fe0d3ef..29529e507d8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3140,7 +3140,9 @@ in
 
   tracker-miners = callPackage ../development/libraries/tracker-miners { };
 
-  tracy = callPackage ../development/tools/tracy { };
+  tracy = callPackage ../development/tools/tracy {
+    inherit (darwin.apple_sdk.frameworks) Carbon AppKit;
+  };
 
   tridactyl-native = callPackage ../tools/networking/tridactyl-native { };
 
