From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] php.packages.phpcs: 3.6.0 -> 3.6.2
Date: Fri, 04 Feb 2022 09:39:40 +0000
Message-ID: <158098.patch.fdb6f8b9d744@nixpkgs.nixlore.dev>
In-Reply-To: <158098@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098/commits/fdb6f8b9d74433d33ed4f271fa2e9eb86ea74186
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phpcbf/default.nix | 12 ++++++------
 pkgs/development/php-packages/phpcs/default.nix  | 16 ++++++++--------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/php-packages/phpcbf/default.nix b/pkgs/development/php-packages/phpcbf/default.nix
index cef7c2986e8f..ba4590fa50d6 100644
--- a/pkgs/development/php-packages/phpcbf/default.nix
+++ b/pkgs/development/php-packages/phpcbf/default.nix
@@ -1,14 +1,12 @@
 { mkDerivation, fetchurl, lib, php, makeWrapper }:
-let
+
+mkDerivation rec {
   pname = "phpcbf";
-  version = "3.6.0";
-in
-mkDerivation {
-  inherit pname version;
+  version = "3.6.2";
 
   src = fetchurl {
     url = "https://github.com/squizlabs/PHP_CodeSniffer/releases/download/${version}/phpcbf.phar";
-    sha256 = "04wb1imm4934mpy2hxcmqh4cn7md1vwmfii39p6mby809325b5z1";
+    sha256 = "sha256-KNdKqqetJRxO0jSB5/oYt1VFDuV4ctIr4Oy4/iH1Dcg=";
   };
 
   dontUnpack = true;
@@ -16,10 +14,12 @@ mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     install -D $src $out/libexec/phpcbf/phpcbf.phar
     makeWrapper ${php}/bin/php $out/bin/phpcbf \
       --add-flags "$out/libexec/phpcbf/phpcbf.phar"
+    runHook postInstall
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/php-packages/phpcs/default.nix b/pkgs/development/php-packages/phpcs/default.nix
index baad111cec55..2b0302f8caf9 100644
--- a/pkgs/development/php-packages/phpcs/default.nix
+++ b/pkgs/development/php-packages/phpcs/default.nix
@@ -1,14 +1,12 @@
 { mkDerivation, fetchurl, makeWrapper, lib, php }:
-let
+
+mkDerivation rec {
   pname = "phpcs";
-  version = "3.6.0";
-in
-mkDerivation {
-  inherit pname version;
+  version = "3.6.2";
 
   src = fetchurl {
     url = "https://github.com/squizlabs/PHP_CodeSniffer/releases/download/${version}/phpcs.phar";
-    sha256 = "0sdi78hrwd3r5p1b38qmp89m41kfszh2qn4n5zhq2dmhsjdhjziz";
+    sha256 = "sha256-wIMs3OPkGcM3ARZA3evQi32qwyNEJQrHz7x5kwlQb3c=";
   };
 
   dontUnpack = true;
@@ -16,16 +14,18 @@ mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     install -D $src $out/libexec/phpcs/phpcs.phar
     makeWrapper ${php}/bin/php $out/bin/phpcs \
       --add-flags "$out/libexec/phpcs/phpcs.phar"
+    runHook postInstall
   '';
 
   meta = with lib; {
-    description = "PHP coding standard tool";
+    description = "Tokenizes PHP files and detects violations of a defined set of coding standards";
+    homepage = "https://github.com/squizlabs/PHP_CodeSniffer";
     license = licenses.bsd3;
-    homepage = "https://squizlabs.github.io/PHP_CodeSniffer/";
     maintainers = with maintainers; [ javaguirre ] ++ teams.php.members;
   };
 }
