From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] n98-magerun2: 6.1.1 -> 7.1.0
Date: Sat, 02 Sep 2023 09:00:19 +0000
Message-ID: <252905.patch.79ffe616fad3@nixpkgs.nixlore.dev>
In-Reply-To: <252905@nixpkgs.nixlore.dev>
References: <252905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252905/commits/79ffe616fad39888e807d324133454c10ced6429
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
- update `src` and minor refactor
- Context: https://github.com/netz98/n98-magerun2/pull/1281
---
 .../tools/misc/n98-magerun2/default.nix       | 49 +++++++++++--------
 1 file changed, 28 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/misc/n98-magerun2/default.nix b/pkgs/development/tools/misc/n98-magerun2/default.nix
index d9c138281ed41..80ffef00444fc 100644
--- a/pkgs/development/tools/misc/n98-magerun2/default.nix
+++ b/pkgs/development/tools/misc/n98-magerun2/default.nix
@@ -1,38 +1,45 @@
-{ stdenv, fetchFromGitHub, makeWrapper, unzip, lib, php }:
+{
+  stdenv
+, fetchurl
+, makeBinaryWrapper
+, php
+, lib
+, unzip
+}:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "n98-magerun2";
-  version = "6.1.1";
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "netz98";
-    repo = "n98-magerun2-dist";
-    rev = version;
-    sha256 = "sha256-D2U1kLG6sOpBHDzNQ/LbiFUknvFhK+rkOPgWvW0pNmY=";
+  version = "7.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/netz98/n98-magerun2/releases/download/${finalAttrs.version}/n98-magerun2.phar";
+    hash = "sha256-DE5q1zoWZ4gJSs5JM5cr157oh5ufD1gaNt9X9vtuW/c=";
   };
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    install -D $src/n98-magerun2 $out/libexec/n98-magerun2/n98-magerun2-${version}.phar
+
+    mkdir -p $out/bin $out/libexec/n98-magerun2
+
+    install -D $src $out/libexec/n98-magerun2/n98-magerun2.phar
     makeWrapper ${php}/bin/php $out/bin/n98-magerun2 \
-      --add-flags "$out/libexec/n98-magerun2/n98-magerun2-${version}.phar" \
+      --add-flags "$out/libexec/n98-magerun2/n98-magerun2.phar" \
       --prefix PATH : ${lib.makeBinPath [ unzip ]}
+
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://magerun.net/category/magerun/";
     description = "The swiss army knife for Magento2 developers";
-    license = licenses.mit;
     homepage = "https://magerun.net/";
-    changelog = "https://magerun.net/category/magerun/";
-    maintainers = teams.php.members;
+    license = lib.licenses.mit;
+    maintainers = lib.teams.php.members;
   };
-}
+})
