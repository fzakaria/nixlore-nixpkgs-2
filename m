From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] composer: Stop exposing composer built from a phar file
Date: Wed, 09 Aug 2023 19:44:59 +0000
Message-ID: <248184.patch.2160ed2bccc3@nixpkgs.nixlore.dev>
In-Reply-To: <248184@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184/commits/2160ed2bccc361c43e841e16b742cdda07f64461
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/composer-local-repo-plugin.nix | 4 +++-
 pkgs/development/php-packages/composer/default.nix    | 4 ++--
 pkgs/top-level/all-packages.nix                       | 2 --
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/php/composer-local-repo-plugin.nix b/pkgs/build-support/php/composer-local-repo-plugin.nix
index 81672762618d..3e918689088d 100644
--- a/pkgs/build-support/php/composer-local-repo-plugin.nix
+++ b/pkgs/build-support/php/composer-local-repo-plugin.nix
@@ -1,6 +1,8 @@
-{ stdenvNoCC, lib, fetchFromGitHub, composer, makeBinaryWrapper }:
+{ callPackage, stdenvNoCC, lib, fetchFromGitHub, makeBinaryWrapper }:
 
 let
+  composer = callPackage ../../development/tools/misc/composer { };
+
   composerKeys = stdenvNoCC.mkDerivation (finalComposerKeysAttrs: {
     pname = "composer-keys";
     version = "fa5a62092f33e094073fbda23bbfc7188df3cbc5";
diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 2d0e7c579d5f..a1459bb2d253 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -1,7 +1,7 @@
-{ lib, fetchFromGitHub, php, composer, unzip, _7zz, xz, git, curl, cacert, makeBinaryWrapper }:
+{ lib, callPackage, fetchFromGitHub, php, unzip, _7zz, xz, git, curl, cacert, makeBinaryWrapper }:
 
 php.buildComposerProject (finalAttrs: {
-  inherit composer;
+  composer = callPackage ../../tools/misc/composer { };
 
   pname = "composer";
   version = "2.6.2";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f128c756ccab..256885a8ce95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17991,8 +17991,6 @@ with pkgs;
 
 
   # PHP interpreters, packages and extensions.
-  composer = callPackage ../development/tools/misc/composer { };
-
   #
   # Set default PHP interpreter, extensions and packages
   php = php82;
