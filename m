From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosImages: add to pkgs
Date: Wed, 05 Jan 2022 05:26:08 +0000
Message-ID: <153551.patch.97a79a4abcf3@nixpkgs.nixlore.dev>
In-Reply-To: <153551@nixpkgs.nixlore.dev>
References: <153551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153551/commits/97a79a4abcf38ce6f6a04351ae032f23bb54ed77
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b6dc7344b9f..aeeb5b63d18a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -111,6 +111,16 @@ with pkgs;
 
   nix-update-script = callPackage ../common-updater/nix-update.nix { };
 
+  ### Push NixOS images into the fixed point
+
+  nixosImages = let
+    system = stdenv.hostPlatform.system;
+    release-packages = (import ../../nixos/release.nix) {
+      supportedSystems = [ stdenv.hostPlatform.system ];
+    };
+  in lib.mapAttrs (name: value: value.${system})
+    { inherit (release-packages) iso_minimal iso_gnome iso_plasma5 amazonImage; };
+
   ### Push NixOS tests inside the fixed point
 
   nixosTests = import ../../nixos/tests/all-tests.nix {
