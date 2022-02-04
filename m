From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] php.packages.box: 2.7.5 -> 3.15.0
Date: Fri, 04 Feb 2022 09:39:38 +0000
Message-ID: <158098.patch.14062550a704@nixpkgs.nixlore.dev>
In-Reply-To: <158098@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098/commits/14062550a7041a7ba3d8c02d21374ad2b921e472
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/box/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
index b19b275019df..42d66dadc576 100644
--- a/pkgs/development/php-packages/box/default.nix
+++ b/pkgs/development/php-packages/box/default.nix
@@ -1,14 +1,12 @@
 { mkDerivation, fetchurl, makeWrapper, lib, php }:
-let
+
+mkDerivation rec {
   pname = "box";
-  version = "2.7.5";
-in
-mkDerivation {
-  inherit pname version;
+  version = "3.15.0";
 
   src = fetchurl {
-    url = "https://github.com/box-project/box2/releases/download/${version}/box-${version}.phar";
-    sha256 = "1zmxdadrv0i2l8cz7xb38gnfmfyljpsaz2nnkjzqzksdmncbgd18";
+    url = "https://github.com/box-project/box/releases/download/${version}/box.phar";
+    sha256 = "sha256-Etngn/WQMIwrUXJB+tXB/hF0gKkPKSbzQ6HgsZRJWzI=";
   };
 
   dontUnpack = true;
@@ -16,16 +14,18 @@ mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     install -D $src $out/libexec/box/box.phar
     makeWrapper ${php}/bin/php $out/bin/box \
       --add-flags "-d phar.readonly=0 $out/libexec/box/box.phar"
+    runHook postInstall
   '';
 
   meta = with lib; {
-    description = "An application for building and managing Phars";
+    description = "Fast, zero config application bundler with PHARs";
+    homepage = "https://github.com/box-project/box";
     license = licenses.mit;
-    homepage = "https://box-project.github.io/box2/";
     maintainers = with maintainers; [ jtojnar ] ++ teams.php.members;
   };
 }
