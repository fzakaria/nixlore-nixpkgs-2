From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] composer: Stop exposing composer built from a phar file
Date: Sun, 09 Apr 2023 09:56:37 +0000
Message-ID: <225401.patch.affe6418f479@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401/commits/affe6418f479cd09888d752c1f41dee291659079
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
index c88e9149f99a..8e317ba42419 100644
--- a/pkgs/build-support/php/composer-local-repo-plugin.nix
+++ b/pkgs/build-support/php/composer-local-repo-plugin.nix
@@ -1,7 +1,9 @@
-{ stdenvNoCC, lib, fetchFromGitHub, composer, makeBinaryWrapper }:
+{ callPackage, stdenvNoCC, lib, fetchFromGitHub, makeBinaryWrapper }:
 
 stdenvNoCC.mkDerivation (finalAttrs:
 let
+  composer = callPackage ../../development/tools/misc/composer { };
+
   composerKeys = stdenvNoCC.mkDerivation (finalComposerKeysAttrs: {
     pname = "composer-keys";
     version = "fa5a62092f33e094073fbda23bbfc7188df3cbc5";
diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 65f3b872ae9d..568af910f1a1 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -1,7 +1,7 @@
-{ lib, fetchFromGitHub, php, composer, unzip, _7zz, xz, git, curl, cacert, makeBinaryWrapper }:
+{ lib, callPackage, fetchFromGitHub, php, unzip, _7zz, xz, git, curl, cacert, makeBinaryWrapper }:
 
 php.buildComposerProject (finalAttrs: {
-  inherit composer;
+  composer = callPackage ../../tools/misc/composer { };
 
   pname = "composer";
   version = "2.5.8";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e050d005e18..a151fb3a2871 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17725,8 +17725,6 @@ with pkgs;
 
 
   # PHP interpreters, packages and extensions.
-  composer = callPackage ../development/tools/misc/composer { };
-
   #
   # Set default PHP interpreter, extensions and packages
   php = php82;
