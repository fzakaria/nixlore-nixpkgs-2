From: "LeUlukai" <le.ulukai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] super-productivity: use electron_13
Date: Wed, 01 Dec 2021 15:13:19 +0000
Message-ID: <148162.patch.61d5e58435cc@nixpkgs.nixlore.dev>
In-Reply-To: <148162@nixpkgs.nixlore.dev>
References: <148162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148162/commits/61d5e58435cca65f085217600c730fdd4110ecaf
X-GitHub-Login: LeUlukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/super-productivity/default.nix | 5 +----
 pkgs/top-level/all-packages.nix                         | 4 +++-
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
index 3c3af363b2d3..86d1cee4e72e 100644
--- a/pkgs/applications/office/super-productivity/default.nix
+++ b/pkgs/applications/office/super-productivity/default.nix
@@ -1,8 +1,5 @@
-{ stdenv , lib , fetchurl , appimageTools , makeWrapper , electron_12 }:
+{ stdenv , lib , fetchurl , appimageTools , makeWrapper , electron }:
 
-let
-  electron = electron_12;
-in
 stdenv.mkDerivation rec {
   pname = "super-productivity";
   version = "7.8.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de0fe8f020fd..8d2e861c61b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25883,7 +25883,9 @@ with pkgs;
 
   srain = callPackage ../applications/networking/irc/srain { };
 
-  super-productivity = callPackage ../applications/office/super-productivity { };
+  super-productivity = callPackage ../applications/office/super-productivity {
+    electron = electron_13;
+  };
 
   wlroots = callPackage ../development/libraries/wlroots {
     inherit (xorg) xcbutilrenderutil;
