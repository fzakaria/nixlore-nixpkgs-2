From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] stdenv.mkDerivation: Add fileset integration with `srcFileset`
Date: Sat, 25 Mar 2023 01:14:07 +0000
Message-ID: <222981.patch.145af37ba736@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/145af37ba7362ba0c59197678ff53590c94b6a64
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a62082fdff3d..1a776046e44e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -163,6 +163,23 @@ let
 
 , env ? { }
 
+# Only applies if `src` is unset
+# If set, requires srcWorkDir to be set too
+# Includes all files from the file set
+, srcFileset ? null
+
+, src ?
+    if srcFileset == null then
+      null
+    else if srcWorkDir == null then
+      throw "stdenv.mkDerivation: Setting the `srcFileset` attribute requires also setting the `srcWorkDir` attribute."
+    else
+      lib.fileset.toSource {
+        root = lib.path.commonAncestor (lib.fileset.getInfluenceBase srcFileset) srcWorkDir;
+        fileset = srcFileset;
+        extraExistingDirs = [ srcWorkDir ];
+      }
+
 , srcWorkDir ? null
 
 , sourceRoot ?
@@ -315,7 +332,7 @@ else let
   derivationArg =
     (removeAttrs attrs
       (["meta" "passthru" "pos"
-       "srcWorkDir"
+       "srcFileset" "srcWorkDir"
        "checkInputs" "installCheckInputs"
        "nativeCheckInputs" "nativeInstallCheckInputs"
        "__contentAddressed"
@@ -462,7 +479,7 @@ else let
 
       inherit outputs;
 
-      inherit sourceRoot;
+      inherit src sourceRoot;
 
     } // lib.optionalAttrs (__contentAddressed) {
       inherit __contentAddressed;
