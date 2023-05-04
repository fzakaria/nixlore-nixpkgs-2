From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] n98-magerun2: use `builbComposerProject` builder
Date: Thu, 04 May 2023 20:51:20 +0000
Message-ID: <229969.patch.862afbcb2380@nixpkgs.nixlore.dev>
In-Reply-To: <229969@nixpkgs.nixlore.dev>
References: <229969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229969/commits/862afbcb2380d91878f3333473ac5cfeda9883c2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/n98-magerun2/default.nix       | 31 +++++--------------
 1 file changed, 8 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/tools/misc/n98-magerun2/default.nix b/pkgs/development/tools/misc/n98-magerun2/default.nix
index d9c138281ed4..0a728ecd303f 100644
--- a/pkgs/development/tools/misc/n98-magerun2/default.nix
+++ b/pkgs/development/tools/misc/n98-magerun2/default.nix
@@ -1,32 +1,17 @@
-{ stdenv, fetchFromGitHub, makeWrapper, unzip, lib, php }:
+{ lib, fetchFromGitHub, php80 }:
 
-let
+php80.buildComposerProject (finalAttrs: {
   pname = "n98-magerun2";
-  version = "6.1.1";
-in
-stdenv.mkDerivation {
-  inherit pname version;
+  version = "7.0.3";
 
   src = fetchFromGitHub {
     owner = "netz98";
-    repo = "n98-magerun2-dist";
-    rev = version;
-    sha256 = "sha256-D2U1kLG6sOpBHDzNQ/LbiFUknvFhK+rkOPgWvW0pNmY=";
+    repo = "n98-magerun2";
+    rev = finalAttrs.version;
+    sha256 = "sha256-nONON259eYPtuJLaBOdMfZ62NVc1e8BYHKhpsqxoLJ8=";
   };
 
-  dontUnpack = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    install -D $src/n98-magerun2 $out/libexec/n98-magerun2/n98-magerun2-${version}.phar
-    makeWrapper ${php}/bin/php $out/bin/n98-magerun2 \
-      --add-flags "$out/libexec/n98-magerun2/n98-magerun2-${version}.phar" \
-      --prefix PATH : ${lib.makeBinPath [ unzip ]}
-    runHook postInstall
-  '';
+  vendorHash = "sha256-OrL/2/InvI1FLaEzEdRe3MngtFlU++RC7lZbiqdWY9k=";
 
   meta = with lib; {
     description = "The swiss army knife for Magento2 developers";
@@ -35,4 +20,4 @@ stdenv.mkDerivation {
     changelog = "https://magerun.net/category/magerun/";
     maintainers = teams.php.members;
   };
-}
+})
