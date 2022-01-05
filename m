From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosImages: conditionally add to pkgs
Date: Wed, 05 Jan 2022 05:26:09 +0000
Message-ID: <153551.patch.fa5098784527@nixpkgs.nixlore.dev>
In-Reply-To: <153551@nixpkgs.nixlore.dev>
References: <153551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153551/commits/fa5098784527d12cf5cb37da0076602589cd86f4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aeeb5b63d18a..e84d07a485b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10,6 +10,7 @@ res: pkgs: super:
 
 with pkgs;
 
+
 {
 
   # A stdenv capable of building 32-bit binaries.  On x86_64-linux,
@@ -111,16 +112,6 @@ with pkgs;
 
   nix-update-script = callPackage ../common-updater/nix-update.nix { };
 
-  ### Push NixOS images into the fixed point
-
-  nixosImages = let
-    system = stdenv.hostPlatform.system;
-    release-packages = (import ../../nixos/release.nix) {
-      supportedSystems = [ stdenv.hostPlatform.system ];
-    };
-  in lib.mapAttrs (name: value: value.${system})
-    { inherit (release-packages) iso_minimal iso_gnome iso_plasma5 amazonImage; };
-
   ### Push NixOS tests inside the fixed point
 
   nixosTests = import ../../nixos/tests/all-tests.nix {
@@ -34211,4 +34202,24 @@ with pkgs;
   };
 
   zthrottle = callPackage ../tools/misc/zthrottle { };
+
+  # Only expose images for mono-platform stdenv's
+  #
+  # Conditional logic must use super, as using pkgs will
+  # cause infinite recursion when trying to determine a fixed point
+
+} // lib.optionalAttrs (super.stdenv.isLinux && (super.hostPlatform.system == super.targetPlatform.system)) {
+  ### Conditionally add nixosImages for testing purposes
+
+  nixosImages = let
+    inherit (hostPlatform) system;
+    release-packages = (import ../../nixos/release.nix) {
+      # make impure settings do not leak into images
+      nixpkgs = { outPath = lib.cleanSource ../../.; revCount = 130979; shortRev = "gfedcba"; };
+      stableBranch = false;
+      supportedSystems = [ system ];
+      configuration = { };
+    };
+  in lib.mapAttrs (name: value: value.${system})
+    { inherit (release-packages) iso_minimal iso_gnome iso_plasma5 amazonImage; };
 }
