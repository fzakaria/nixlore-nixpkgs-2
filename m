From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] phpPackages.phan: use `builbComposerProject` builder
Date: Sun, 09 Apr 2023 09:56:23 +0000
Message-ID: <225401.patch.0229594a53d0@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401/commits/0229594a53d032a5dbb4bbe9599bfc0d3605ab71
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/php-packages/phan/default.nix | 44 +++++++------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/php-packages/phan/default.nix b/pkgs/development/php-packages/phan/default.nix
index 570d96ac2df7..9df39b94299d 100644
--- a/pkgs/development/php-packages/phan/default.nix
+++ b/pkgs/development/php-packages/phan/default.nix
@@ -1,33 +1,23 @@
-{ lib
-, php
-, mkDerivation
-, fetchurl
-, makeWrapper
-}:
-let
-  php' = php.withExtensions ({ enabled, all }: enabled ++ [ all.ast ]);
-in
-mkDerivation rec {
+{ lib, fetchFromGitHub, php }:
+
+php.buildComposerProject (finalAttrs: {
   pname = "phan";
-  version = "5.4.1";
+  version = "5.4.2";
 
-  src = fetchurl {
-    url = "https://github.com/phan/phan/releases/download/${version}/phan.phar";
-    hash = "sha256-DJr1BWAfNI3hYvmBui5Dp+n7ec+f+gkOso21KEd6m8I=";
+  src = fetchFromGitHub {
+    owner = "phan";
+    repo = "phan";
+    rev = finalAttrs.version;
+    hash = "sha256-AoY0+2v9wXQQzrNLo3xnuq8djZg15epiV748/pUtBqM=";
   };
 
-  dontUnpack = true;
-
-  nativeBuildInputs = [ makeWrapper ];
+  php = php.buildEnv {
+    extensions = ({ enabled, all }: enabled ++ (with all; [
+      ast
+    ]));
+  };
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    install -D $src $out/libexec/phan/phan.phar
-    makeWrapper ${php'}/bin/php $out/bin/phan \
-      --add-flags "$out/libexec/phan/phan.phar"
-    runHook postInstall
-  '';
+  vendorHash = "sha256-X7HN0CGyjQ+Q93EaXfOt9Nf4S2NxwA4zDVIcW2ob7Xc=";
 
   meta = with lib; {
     description = "Static analyzer for PHP";
@@ -37,6 +27,6 @@ mkDerivation rec {
     '';
     license = licenses.mit;
     homepage = "https://github.com/phan/phan";
-    maintainers = [ maintainers.apeschar ];
+    maintainers = with maintainers; [ apeschar ] ++ teams.php.members;
   };
-}
+})
