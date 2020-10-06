From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ogre: 1.12.1 -> 1.12.9
Date: Tue, 06 Oct 2020 13:44:56 +0000
Message-ID: <99727.patch.8abc126f0434@nixpkgs.nixlore.dev>
In-Reply-To: <99727@nixpkgs.nixlore.dev>
References: <99727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99727/commits/8abc126f04340bd70ac72eae0439cdefcd39f3a6
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And enable build on darwin.
---
 pkgs/development/libraries/ogre/default.nix | 40 ++++++++++++++++-----
 pkgs/top-level/all-packages.nix             |  6 +++-
 2 files changed, 36 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index e93dfdfb144e..901971440d1e 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -24,20 +24,35 @@
 , unzip
 , libXrender
 , SDL2
+, pugixml
+, writeScriptBin
+, rsync
+, Foundation
+, AppKit
+, AGL
+, Cocoa
+, libobjc
 , withNvidiaCg ? false
 , nvidia_cg_toolkit
 , withSamples ? false
 }:
 
+let
+  ditto = writeScriptBin "ditto"''
+    #!${stdenv.shell}
+    ${rsync}/bin/rsync "$@"
+  '';
+in
+
 stdenv.mkDerivation rec {
   pname = "ogre";
-  version = "1.12.1";
+  version = "1.12.9";
 
   src = fetchFromGitHub {
     owner = "OGRECave";
     repo = "ogre";
     rev = "v${version}";
-    sha256 = "sha256-FHW0+DZhw6MLlhjh4DRYhA+6vBBXMN9K6GEVoR6P5kM=";
+    sha256 = "sha256-uv61SuZzmBZKConOHYKEv9/QHWUcS6MmdHl6GwbkFyw=";
   };
 
   # fix for ARM. sys/sysctl.h has moved in later glibcs, and
@@ -51,13 +66,11 @@ stdenv.mkDerivation rec {
   cmakeFlags = [ "-DOGRE_BUILD_DEPENDENCIES=OFF" "-DOGRE_BUILD_SAMPLES=${toString withSamples}" ]
     ++ map (x: "-DOGRE_BUILD_PLUGIN_${x}=on")
     ([ "BSP" "OCTREE" "PCZ" "PFX" ] ++ lib.optional withNvidiaCg "CG")
-    ++ map (x: "-DOGRE_BUILD_RENDERSYSTEM_${x}=on") [ "GL" ];
-
+    ++ map (x: "-DOGRE_BUILD_RENDERSYSTEM_${x}=on") [ "GL" ]
+    ++ lib.optionals stdenv.isDarwin [ "-DOGRE_ENABLE_PRECOMPILED_HEADERS=false" ];
 
   nativeBuildInputs = [ cmake unzip pkg-config ];
-  buildInputs =
-    [
-      cmake
+  buildInputs = [
       libGLU
       libGL
       freetype
@@ -78,13 +91,22 @@ stdenv.mkDerivation rec {
       libICE
       libXrender
       SDL2
-    ] ++ lib.optional withNvidiaCg nvidia_cg_toolkit;
+      pugixml
+  ] ++ lib.optional withNvidiaCg nvidia_cg_toolkit
+    ++ lib.optionals stdenv.isDarwin [
+      libobjc
+      Foundation
+      AppKit
+      Cocoa
+      AGL
+      ditto
+  ];
 
   meta = {
     description = "A 3D engine";
     homepage = "https://www.ogre3d.org/";
     maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65c5b9e133f0..e1eaf1028a05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19496,7 +19496,11 @@ with pkgs;
 
   ode = callPackage ../development/libraries/ode { };
 
-  ogre = callPackage ../development/libraries/ogre {};
+  ogre = callPackage ../development/libraries/ogre {
+    inherit (darwin.apple_sdk.frameworks) Foundation AppKit Cocoa AGL;
+    inherit (darwin) libobjc;
+  };
+
   ogre1_9 = callPackage ../development/libraries/ogre/1.9.x.nix {};
   ogre1_10 = callPackage ../development/libraries/ogre/1.10.x.nix {};
 
