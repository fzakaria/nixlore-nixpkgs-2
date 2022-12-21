From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] php.packages.grumphp: 1.8.1 -> 1.15.0
Date: Wed, 21 Dec 2022 11:23:46 +0000
Message-ID: <207092.patch.3fdc1021b5d4@nixpkgs.nixlore.dev>
In-Reply-To: <207092@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092/commits/3fdc1021b5d4ce58bdd2ea181216244607d467aa
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/grumphp/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
index eb74c5ad0419..e16eb75b72a4 100644
--- a/pkgs/development/php-packages/grumphp/default.nix
+++ b/pkgs/development/php-packages/grumphp/default.nix
@@ -1,11 +1,13 @@
-{ mkDerivation, fetchurl, makeWrapper, lib, php }:
+{ mkDerivation, fetchFromGitHub, makeWrapper, lib, php }:
 mkDerivation rec {
   pname = "grumphp";
-  version = "1.8.1";
+  version = "1.15.0";
 
-  src = fetchurl {
-    url = "https://github.com/phpro/${pname}/releases/download/v${version}/${pname}.phar";
-    sha256 = "sha256-3XPMyH2F3ZfRr8DmvlBY3Z6uolhaRraQxwKIskIwPq8=";
+  src = fetchFromGitHub {
+    repo = "grumphp-shim";
+    owner = "phpro";
+    rev = "v${version}";
+    sha256 = "EEbFsOIL/weafaQ+racJaKc4bzsWZKuMNmZ273jeRto=";
   };
 
   dontUnpack = true;
@@ -15,7 +17,7 @@ mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
-    install -D $src $out/libexec/${pname}/grumphp.phar
+    install -D $src/grumphp.phar $out/libexec/${pname}/grumphp.phar
     makeWrapper ${php}/bin/php $out/bin/grumphp \
       --add-flags "$out/libexec/${pname}/grumphp.phar"
     runHook postInstall
@@ -26,5 +28,6 @@ mkDerivation rec {
     homepage = "https://github.com/phpro/grumphp";
     license = licenses.mit;
     maintainers = teams.php.members;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
