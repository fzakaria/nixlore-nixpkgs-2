From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpPackages.composer: switch to `finalAttrs` pattern
Date: Mon, 03 Jul 2023 16:38:15 +0000
Message-ID: <241309.patch.39bea5f1ba4b@nixpkgs.nixlore.dev>
In-Reply-To: <241309@nixpkgs.nixlore.dev>
References: <241309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241309/commits/39bea5f1ba4b81eb2e06a58908b68f39d6d85290
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/composer/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index e28eff31f721..2a563397656a 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -1,11 +1,11 @@
 { mkDerivation, fetchurl, makeBinaryWrapper, unzip, lib, php }:
 
-mkDerivation rec {
+mkDerivation (finalAttrs: {
   pname = "composer";
   version = "2.5.8";
 
   src = fetchurl {
-    url = "https://github.com/composer/composer/releases/download/${version}/composer.phar";
+    url = "https://github.com/composer/composer/releases/download/${finalAttrs.version}/composer.phar";
     hash = "sha256-8Hk0+tRPkEjA3IdaUGzKMcwnlNauv8GGfzsfv0jc4sU=";
   };
 
@@ -24,10 +24,10 @@ mkDerivation rec {
   '';
 
   meta = {
-    changelog = "https://github.com/composer/composer/releases/tag/${version}";
+    changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
     description = "Dependency Manager for PHP";
     homepage = "https://getcomposer.org/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ offline ] ++ lib.teams.php.members;
   };
-}
+})
