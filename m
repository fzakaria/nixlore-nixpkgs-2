From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] update based on review from Jan
Date: Fri, 07 Apr 2023 08:23:45 +0000
Message-ID: <225129.patch.2fa4b35f1bb3@nixpkgs.nixlore.dev>
In-Reply-To: <225129@nixpkgs.nixlore.dev>
References: <225129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225129/commits/2fa4b35f1bb3c1065d9697b3185544556b50ec44
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/phpactor/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
index e1b98a5d3fa1..8c19e66a38c7 100644
--- a/pkgs/development/tools/phpactor/default.nix
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, fetchFromGitHub, php, composer }:
+{ lib, stdenvNoCC, fetchFromGitHub, php }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "phpactor";
@@ -12,7 +12,10 @@ stdenvNoCC.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    composer
+    php.packages.composer
+  ];
+
+  buildInputs = [
     php
   ];
 
@@ -25,7 +28,7 @@ stdenvNoCC.mkDerivation rec {
       --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
       --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${src.rev}",'
 
-    composer install --no-interaction --optimize-autoloader --no-dev --no-scripts
+    ${php.packages.composer}/bin/composer install --no-interaction --optimize-autoloader --no-dev --no-scripts
 
     runHook postBuild
   '';
@@ -44,7 +47,7 @@ stdenvNoCC.mkDerivation rec {
   outputHashAlgo = "sha256";
   outputHash = {
       aarch64-linux = "sha256-DeTJV0kBV83vJXgrK7qiTHxXjBQY+SNwj1HhFi48cMw=";
-      x86_64-linux = "sha256-6TrevEWIlsv3D3hp5x8vrbgP0wuSmahxFe2yapFaAAE=";
+      x86_64-linux = "sha256-2ddQ0jrNPuiiFRw9kxhnNwcA1GYKpCBlgo0/p+W/q+c=";
       x86_64-darwin = "sha256-IERtY7Eb1OMDagnblKMIk33Z0VO/qnhhI0UIAlTnDCY=";
     }.${stdenvNoCC.system};
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89230603a813..ab87a14b24c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16755,7 +16755,7 @@ with pkgs;
   php80Extensions = recurseIntoAttrs php80.extensions;
   php80Packages = recurseIntoAttrs php80.packages;
 
-  phpactor = callPackage ../development/tools/phpactor { inherit (__splicedPackages.phpPackages) composer; };
+  phpactor = callPackage ../development/tools/phpactor { };
 
   picoc = callPackage ../development/interpreters/picoc { };
 
