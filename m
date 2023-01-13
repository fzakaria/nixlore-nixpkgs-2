From: "tross" <tross@ezoic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos: make lib overridable
Date: Fri, 13 Jan 2023 19:26:29 +0000
Message-ID: <210568.patch.46e9c62c5f2c@nixpkgs.nixlore.dev>
In-Reply-To: <210568@nixpkgs.nixlore.dev>
References: <210568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210568/commits/46e9c62c5f2c170266897999d7605e8a22e8ad4d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix | 2 +-
 nixos/release.nix       | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index deb428d1bec0..edd8a94b2221 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -21,7 +21,7 @@ let
   };
 
   nixpkgs' = builtins.removeAttrs (import ../pkgs/top-level/release.nix {
-    inherit supportedSystems;
+    inherit supportedSystems lib;
     nixpkgs = nixpkgsSrc;
   }) [ "unstable" ];
 
diff --git a/nixos/release.nix b/nixos/release.nix
index 946379bcd661..175e756895a5 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -1,12 +1,12 @@
-with import ../lib;
-
-{ nixpkgs ? { outPath = cleanSource ./..; revCount = 130979; shortRev = "gfedcba"; }
+{ lib ? import ../lib
+, nixpkgs ? { outPath = lib.cleanSource ./..; revCount = 130979; shortRev = "gfedcba"; }
 , stableBranch ? false
 , supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]
 , configuration ? {}
 }:
 
-with import ../pkgs/top-level/release-lib.nix { inherit supportedSystems; };
+with lib;
+with import ../pkgs/top-level/release-lib.nix { inherit supportedSystems lib; };
 
 let
 
