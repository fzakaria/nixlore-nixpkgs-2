From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] Remove srcFileset stdenv.mkDerivation attribute again
Date: Sat, 25 Mar 2023 01:14:10 +0000
Message-ID: <222981.patch.5b0229c29227@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/5b0229c29227096ad58a4485a55714e99b6c6cad
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @roberth, this shouldn't be part of stdenv.mkDerivation,
it's too specialized. Also it's not that necessary, lib.fileset.toSource
and srcWorkDir are very self-explanatory
---
 pkgs/stdenv/generic/make-derivation.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 1a776046e44e..aecfc6aab47f 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -163,22 +163,7 @@ let
 
 , env ? { }
 
-# Only applies if `src` is unset
-# If set, requires srcWorkDir to be set too
-# Includes all files from the file set
-, srcFileset ? null
-
-, src ?
-    if srcFileset == null then
-      null
-    else if srcWorkDir == null then
-      throw "stdenv.mkDerivation: Setting the `srcFileset` attribute requires also setting the `srcWorkDir` attribute."
-    else
-      lib.fileset.toSource {
-        root = lib.path.commonAncestor (lib.fileset.getInfluenceBase srcFileset) srcWorkDir;
-        fileset = srcFileset;
-        extraExistingDirs = [ srcWorkDir ];
-      }
+, src ? null
 
 , srcWorkDir ? null
 
@@ -191,7 +176,7 @@ let
       throw "stdenv.mkDerivation: The `srcWorkDir` attribute \"${toString srcWorkDir}\" does not exist."
     else if lib.filesystem.pathType srcWorkDir != "directory" then
       throw "stdenv.mkDerivation: The `srcWorkDir` attribute \"${toString srcWorkDir}\" is not a directory"
-    # All of the following conditions for `src` are always fulfilled if `src` is set via `srcFileset`
+    # All of the following conditions are always fulfilled if `src = lib.fileset.toSource { ... }`
     else if ! src._isLibCleanSourceWith or false then
       throw "stdenv.mkDerivation: If the `srcWorkDir` attribute is set, `src` must be a source-like value produced by the functions in `lib.sources`."
     else if ! builtins.isPath src.origSrc then
@@ -332,7 +317,7 @@ else let
   derivationArg =
     (removeAttrs attrs
       (["meta" "passthru" "pos"
-       "srcFileset" "srcWorkDir"
+       "srcWorkDir"
        "checkInputs" "installCheckInputs"
        "nativeCheckInputs" "nativeInstallCheckInputs"
        "__contentAddressed"
