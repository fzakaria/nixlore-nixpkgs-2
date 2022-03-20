From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pleroma: fix cookieFile for existing setups
Date: Sun, 20 Mar 2022 12:21:05 +0000
Message-ID: <164965.patch.87e31c7e1fdf@nixpkgs.nixlore.dev>
In-Reply-To: <164965@nixpkgs.nixlore.dev>
References: <164965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164965/commits/87e31c7e1fdf10dcb35858ac763b89688aa5b637
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pleroma.nix | 4 ++--
 pkgs/servers/pleroma/default.nix              | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
index c6d4c14dcb7e..0aebf767fc8c 100644
--- a/nixos/modules/services/networking/pleroma.nix
+++ b/nixos/modules/services/networking/pleroma.nix
@@ -1,7 +1,7 @@
 { config, options, lib, pkgs, stdenv, ... }:
 let
   cfg = config.services.pleroma;
-  cookieFile = "/var/lib/pleroma/.cookie";
+  inherit (config.services.pleroma.package) cookieFile;
 in {
   options = {
     services.pleroma = with lib; {
@@ -9,7 +9,7 @@ in {
 
       package = mkOption {
         type = types.package;
-        default = pkgs.pleroma.override { inherit cookieFile; };
+        default = pkgs.pleroma;
         defaultText = literalExpression "pkgs.pleroma";
         description = "Pleroma package to use.";
       };
diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index dd4025a76c09..7c87f8def030 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -2,7 +2,7 @@
 , fetchFromGitHub, fetchFromGitLab
 , file, cmake, bash
 , nixosTests, writeText
-, cookieFile ? null
+, cookieFile ? "/var/lib/pleroma/.cookie"
 , ...
 }:
 
@@ -226,7 +226,7 @@ beamPackages.mixRelease rec {
 
   passthru = {
     tests.pleroma = nixosTests.pleroma;
-    inherit mixNixDeps;
+    inherit mixNixDeps cookieFile;
   };
 
   meta = with lib; {
