From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snipe-it: Pin to PHP 8.1
Date: Wed, 05 Jul 2023 07:03:10 +0000
Message-ID: <241612.patch.e348447387cd@nixpkgs.nixlore.dev>
In-Reply-To: <241612@nixpkgs.nixlore.dev>
References: <241612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241612/commits/e348447387cd935760d4661ad27dbc5285340013
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build failure for Snipe-IT after 3bb38590495 bumped the
default PHP version to 8.2.

Resolves #241556
---
 pkgs/servers/web-apps/snipe-it/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix            | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
index 8a231c33d256..c2ff95f93da0 100644
--- a/pkgs/servers/web-apps/snipe-it/default.nix
+++ b/pkgs/servers/web-apps/snipe-it/default.nix
@@ -5,11 +5,13 @@
 , dataDir ? "/var/lib/snipe-it"
 , mariadb
 , nixosTests
+, php
+, phpPackages
 }:
 
 let
   package = (import ./composition.nix {
-    inherit pkgs;
+    inherit pkgs php phpPackages;
     inherit (stdenv.hostPlatform) system;
     noDev = true; # Disable development dependencies
   }).overrideAttrs (attrs : {
@@ -44,6 +46,7 @@ in package.override rec {
   };
 
   passthru.tests = nixosTests.snipe-it;
+  passthru.phpPackage = php;
 
   meta = with lib; {
     description = "A free open source IT asset/license management system";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dee2440bbe9e..fd775630be80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26738,7 +26738,10 @@ with pkgs;
 
   smcroute = callPackage ../servers/smcroute { };
 
-  snipe-it = callPackage ../servers/web-apps/snipe-it { };
+  snipe-it = callPackage ../servers/web-apps/snipe-it {
+    php = php81;
+    phpPackages = php81Packages;
+  };
 
   sogo = callPackage ../servers/web-apps/sogo { };
 
