From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ogre 1.10.x: enable build on darwin
Date: Tue, 06 Oct 2020 13:44:57 +0000
Message-ID: <99727.patch.86a8ce70ae99@nixpkgs.nixlore.dev>
In-Reply-To: <99727@nixpkgs.nixlore.dev>
References: <99727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99727/commits/86a8ce70ae990f5c48db3645bc2c49253d6656cc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogre/1.10.x.nix | 30 +++++++++++++++++++---
 pkgs/top-level/all-packages.nix            |  5 +++-
 2 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/ogre/1.10.x.nix b/pkgs/development/libraries/ogre/1.10.x.nix
index cd65630879ef..00321d2f2ebb 100644
--- a/pkgs/development/libraries/ogre/1.10.x.nix
+++ b/pkgs/development/libraries/ogre/1.10.x.nix
@@ -6,7 +6,20 @@
 , libXxf86vm, libICE
 , libXrender
 , withNvidiaCg ? false, nvidia_cg_toolkit
-, withSamples ? false }:
+, withSamples ? false
+, writeScriptBin
+, rsync
+, libobjc
+, Foundation
+, AppKit
+, Cocoa
+, AGL }:
+
+let ditto = writeScriptBin "ditto" ''
+              #!${stdenv.shell}
+              ${rsync}/bin/rsync "$@"
+            '';
+in
 
 stdenv.mkDerivation rec {
   pname = "ogre";
@@ -28,7 +41,8 @@ stdenv.mkDerivation rec {
   cmakeFlags = [ "-DOGRE_BUILD_SAMPLES=${toString withSamples}" ]
     ++ map (x: "-DOGRE_BUILD_PLUGIN_${x}=on")
            ([ "BSP" "OCTREE" "PCZ" "PFX" ] ++ lib.optional withNvidiaCg "CG")
-    ++ map (x: "-DOGRE_BUILD_RENDERSYSTEM_${x}=on") [ "GL" ];
+    ++ map (x: "-DOGRE_BUILD_RENDERSYSTEM_${x}=on") [ "GL" ]
+    ++ lib.optionals stdenv.isDarwin [ "-DOGRE_ENABLE_PRECOMPILED_HEADERS=false" ];
 
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs =
@@ -38,13 +52,21 @@ stdenv.mkDerivation rec {
      libX11 libXmu libSM
      libXxf86vm libICE
      libXrender
-   ] ++ lib.optional withNvidiaCg nvidia_cg_toolkit;
+   ] ++ lib.optional withNvidiaCg nvidia_cg_toolkit
+   ++ lib.optionals stdenv.isDarwin [
+      libobjc
+      Foundation
+      AppKit
+      Cocoa
+      AGL
+      ditto
+    ];
 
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
index e1eaf1028a05..63a1479774bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19502,7 +19502,10 @@ with pkgs;
   };
 
   ogre1_9 = callPackage ../development/libraries/ogre/1.9.x.nix {};
-  ogre1_10 = callPackage ../development/libraries/ogre/1.10.x.nix {};
+  ogre1_10 = callPackage ../development/libraries/ogre/1.10.x.nix {
+    inherit (darwin.apple_sdk.frameworks) Foundation AppKit Cocoa AGL;
+    inherit (darwin) libobjc;
+  };
 
   ogrepaged = callPackage ../development/libraries/ogrepaged { };
 
