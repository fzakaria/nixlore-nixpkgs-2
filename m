From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] WIP stdenv.mkDerivation: Support sources with subpath
Date: Fri, 05 Feb 2021 23:28:59 +0000
Message-ID: <112083.patch.6c923fa09e2a@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/6c923fa09e2ac5ac35d5e654a118a9af40a43f8b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix                         |  6 ++++++
 pkgs/stdenv/generic/make-derivation.nix | 22 ++++++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index 7f4c34ccd3b6..41eefeb94b38 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -144,6 +144,9 @@ let
   # points at the location of `base`. The returned source will be a reference
   # to a subpath of a store path when it is necessary to accomodate for the
   # relative locations of `extras`.
+  #
+  # When used in the `stdenv` `src` parameter, the whole source will be copied
+  # and the build script will `cd` into the path that corresponds to `base`.
   extend = base: lib.foldl union base;
 
   # Almost the identity of sources.extend when it comes to the filter function;
@@ -155,6 +158,9 @@ let
   #
   # Produce a new source identical to `source` except its string interpolation
   # (or `outPath`) resolves to a subpath that corresponds to `path`.
+  #
+  # When used in the `stdenv` `src` parameter, the whole of `source` will be
+  # copied and the build script will `cd` into the path that corresponds to `path`.
   pointAt = path: src:
     let
       orig = toSourceAttributes src;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 4536024c5118..fd18403c83b4 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -89,6 +89,8 @@ in rec {
 
     , patches ? []
 
+    , src ? null
+
     , __contentAddressed ?
       (! attrs ? outputHash) # Fixed-output drvs can't be content addressed too
       && (config.contentAddressedByDefault or false)
@@ -264,6 +266,26 @@ in rec {
           inherit doCheck doInstallCheck;
 
           inherit outputs;
+
+          src =
+            if attrs ? src.root && attrs ? src.subpath then
+              src.root
+            else
+              src;
+
+          subpath =
+            if attrs ? src.root && attrs ? src.subpath && attrs.src.subpath != [] then
+              lib.concatStringsSep "/" src.subpath
+            else
+              null;
+
+          # TODO simplify by adding to unpackPhase instead.
+          #      I haven't done it yet to avoid a mass rebuild while working on this.
+          postUnpack = if attrs ? src.root && attrs ? src.subpath && attrs.src.subpath != [] then ''
+            sourceRoot="$sourceRoot/$subpath"
+            ${attrs.postUnpack or ""}
+          '' else attrs.postUnpack or null;
+
         } // lib.optionalAttrs (__contentAddressed) {
           inherit __contentAddressed;
           # Provide default values for outputHashMode and outputHashAlgo because
