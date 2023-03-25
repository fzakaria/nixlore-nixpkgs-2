From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] Integrate sources with subpaths into mkDerivation
Date: Sat, 25 Mar 2023 01:13:47 +0000
Message-ID: <222981.patch.4576c6767522@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/4576c676752232a33a51ba565dbf8d4f8cdcf463
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make root, subpath internal

Adapted from https://github.com/NixOS/nixpkgs/pull/112083

Co-Authored-By: Robert Hensing <robert@roberthensing.nl>
---
 lib/fileset.nix                         |  8 ++++----
 pkgs/stdenv/generic/make-derivation.nix | 14 ++++++++++++++
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index d975068ebc91..40391960593f 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -438,8 +438,8 @@ in {
       fileset :: FileSet,
     } -> {
       outPath :: String,
-      root :: String,
-      subpath :: String,
+      _root :: String,
+      _subpath :: String,
     }
   */
   importToStore = { name ? "source", base ? entryPoint, entryPoint, fileset }:
@@ -497,8 +497,8 @@ in {
       };
       components = removePrefix base entryPoint;
     in {
-      inherit root;
-      subpath = toSubpath components;
+      _root = root;
+      _subpath = toSubpath components;
       outPath =
         if components == [] then
           root
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 40ad357739b7..52ddc9bc434d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -437,6 +437,20 @@ else let
       inherit doCheck doInstallCheck;
 
       inherit outputs;
+
+      ${if attrs ? src then "src" else null} =
+        if attrs.src ? _root && attrs.src ? _subpath then
+          attrs.src.root
+        else
+          attrs.src;
+
+      # TODO simplify by adding to unpackPhase instead.
+      #      This wasn't done yet to avoid a mass rebuild while working on this.
+      postUnpack = if attrs.src ? _root && attrs.src ? _subpath && attrs.src._subpath != "./." then ''
+        sourceRoot="$sourceRoot"/${lib.escapeShellArg attrs.src._subpath}
+        ${attrs.postUnpack or ""}
+      '' else attrs.postUnpack or null;
+
     } // lib.optionalAttrs (__contentAddressed) {
       inherit __contentAddressed;
       # Provide default values for outputHashMode and outputHashAlgo because
