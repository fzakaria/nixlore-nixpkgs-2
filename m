From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] php.extensions.redis: update `src` attribute
Date: Sat, 24 Dec 2022 18:36:50 +0000
Message-ID: <207605.patch.4c5efee1da23@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605/commits/4c5efee1da232e98bd0998cf7e67908171e715b1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it can be automatically updated with `nix-update`
---
 pkgs/development/php-packages/redis/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/redis/default.nix b/pkgs/development/php-packages/redis/default.nix
index b54d85b73ecb..42cc89b4874c 100644
--- a/pkgs/development/php-packages/redis/default.nix
+++ b/pkgs/development/php-packages/redis/default.nix
@@ -1,16 +1,24 @@
-{ buildPecl, lib, php }:
+{ buildPecl, lib, php, fetchFromGitHub }:
 
-buildPecl {
+let
+  version = "5.3.7";
+in buildPecl {
+  inherit version;
   pname = "redis";
 
-  version = "5.3.7";
-  sha256 = "sha256-uVgWbM2k9AvRfGmY+eIjkCGuZERnzYrVwV3vQgqtZbA=";
+  src = fetchFromGitHub {
+    repo = "phpredis";
+    owner = "phpredis";
+    rev = version;
+    sha256 = "sha256-Cc9Mtx28j3kpyV8Yq+JSYQt5XQnELaVjuUbkkbG45kw=";
+  };
 
   internalDeps = with php.extensions; [
     session
   ];
 
   meta = with lib; {
+    changelog = "https://github.com/phpredis/phpredis/releases/tag/${version}";
     description = "PHP extension for interfacing with Redis";
     license = licenses.php301;
     homepage = "https://github.com/phpredis/phpredis/";
