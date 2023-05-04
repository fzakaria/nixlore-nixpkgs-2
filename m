From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] phpPackages.box: use `buildComposerProject` builder
Date: Thu, 04 May 2023 20:51:26 +0000
Message-ID: <229969.patch.53981c1ebbcd@nixpkgs.nixlore.dev>
In-Reply-To: <229969@nixpkgs.nixlore.dev>
References: <229969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229969/commits/53981c1ebbcdcb2400a3413ec4c3109ac1c4d622
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/box/default.nix | 36 ++++++++-----------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
index 7ba5246d8a76..ec616ff6d3ee 100644
--- a/pkgs/development/php-packages/box/default.nix
+++ b/pkgs/development/php-packages/box/default.nix
@@ -1,29 +1,23 @@
-{ mkDerivation, fetchurl, makeWrapper, lib, php }:
+{ fetchFromGitHub, lib, php }:
 
-let
+php.buildComposerProject (finalAttrs: {
   pname = "box";
-  version = "4.2.0";
-in
-mkDerivation {
-  inherit pname version;
+  version = "4.3.8";
 
-  src = fetchurl {
-    url = "https://github.com/box-project/box/releases/download/${version}/box.phar";
-    sha256 = "sha256-9pPhqFq9t3MKI/y6/7iCYB8ddWFrafGVcV/k+Exb+KQ=";
+  src = fetchFromGitHub {
+    owner = "box-project";
+    repo = "box";
+    rev = finalAttrs.version;
+    hash = "sha256-v1J84nqaX36DrLLH5kld+8NIymqtt5/5nJWJNCBVFRE=";
   };
 
-  dontUnpack = true;
-
-  nativeBuildInputs = [ makeWrapper ];
+  php = php.buildEnv {
+    extraConfig = ''
+      phar.readonly=0
+    '';
+  };
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    install -D $src $out/libexec/box/box.phar
-    makeWrapper ${php}/bin/php $out/bin/box \
-      --add-flags "-d phar.readonly=0 $out/libexec/box/box.phar"
-    runHook postInstall
-  '';
+  vendorHash = "sha256-IxI/bWbtahD/UCvvR47n3zwb16sya0hgoVyS+OpWZcg=";
 
   meta = with lib; {
     changelog = "https://github.com/box-project/box/releases/tag/${version}";
@@ -32,4 +26,4 @@ mkDerivation {
     homepage = "https://github.com/box-project/box";
     maintainers = with maintainers; [ jtojnar ] ++ teams.php.members;
   };
-}
+})
