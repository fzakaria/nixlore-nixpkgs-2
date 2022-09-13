From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pixelfed: add overridable datadir
Date: Tue, 13 Sep 2022 17:03:36 +0000
Message-ID: <191092.patch.1b6830d28568@nixpkgs.nixlore.dev>
In-Reply-To: <191092@nixpkgs.nixlore.dev>
References: <191092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191092/commits/1b6830d285689d96d28ffe9f7792d080dac37b3e
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/pixelfed/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/web-apps/pixelfed/default.nix b/pkgs/servers/web-apps/pixelfed/default.nix
index 4b7e3e197c2d..c0951b558a85 100644
--- a/pkgs/servers/web-apps/pixelfed/default.nix
+++ b/pkgs/servers/web-apps/pixelfed/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , phpPackages
 , pkgs
+, dataDir ? "/var/lib/pixelfed"
 }:
 
 let
@@ -10,7 +11,17 @@ let
     inherit pkgs;
     inherit (stdenv.hostPlatform) system;
     noDev = true; # Disable development dependencies
+  }).overrideAttrs (attrs : {
+    installPhase = attrs.installPhase + ''
+      rm -R $out/bootstrap/cache $out/storage
+      ln -s ${dataDir}/.env $out/.env
+      ln -s ${dataDir}/storage $out/
+      ln -s ${dataDir}/storage/app/public $out/public/storage
+      ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
+      chmod +x $out/artisan
+    '';
   });
+
 in package.override rec {
   pname = "pixelfed";
   version = "UNSTABLE-01-09-2022";
