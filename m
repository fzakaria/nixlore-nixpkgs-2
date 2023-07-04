From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpExtensions.blackfire: fix update script
Date: Tue, 04 Jul 2023 19:24:12 +0000
Message-ID: <241543.patch.c970c3569895@nixpkgs.nixlore.dev>
In-Reply-To: <241543@nixpkgs.nixlore.dev>
References: <241543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241543/commits/c970c3569895b2bda4aa913252ba2095685d17b5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue introduced in https://github.com/NixOS/nixpkgs/pull/241072
---
 pkgs/development/tools/misc/blackfire/php-probe.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/blackfire/php-probe.nix b/pkgs/development/tools/misc/blackfire/php-probe.nix
index 6d17cc582cee..209f2ff84d3f 100644
--- a/pkgs/development/tools/misc/blackfire/php-probe.nix
+++ b/pkgs/development/tools/misc/blackfire/php-probe.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
       fi
 
       for source in ${lib.concatStringsSep " " (builtins.attrNames finalAttrs.passthru.updateables)}; do
-        update-source-version "$UPDATE_NIX_ATTR_PATH.updateables.$source" "0" "${lib.fakeSha256}"
+        update-source-version "$UPDATE_NIX_ATTR_PATH.updateables.$source" "0" "sha256-${lib.fakeSha256}"
         update-source-version "$UPDATE_NIX_ATTR_PATH.updateables.$source" "$NEW_VERSION"
       done
     '';
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
         createUpdateable = path: _value:
           lib.nameValuePair
             (createName path)
-            (finalAttrs.self.overrideAttrs (attrs: {
+            (finalAttrs.finalPackage.overrideAttrs (attrs: {
               src = makeSource (createSourceParams path);
             }));
 
