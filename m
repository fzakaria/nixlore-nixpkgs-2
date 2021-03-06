From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocaml-ng.ocamlPackages*: only build whitelisted packages on hydra
Date: Sat, 06 Mar 2021 11:35:35 +0000
Message-ID: <115246.patch.b1db382a2606@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246/commits/b1db382a2606196f0157747fff7e99084dd79ae0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

recurseIntoAttrs creates _a lot_ of new build jobs for hydra for often
little gain, i. e. the older package sets have a lot of broken packages
that aren't really used by anyone, effectively wasting CPU time.
Nevertheless it is nice to have them evaluated to find serious
evaluation errors and to have the compilers and essential build tools
as well as common dependencies built by hydra.

This is achieved in this commit by conditionally adding an override
setting hydraPlatforms = [] for all except a few whitelisted packages
for the non-standard ocamlPackages sets. Currently the list is very
short, but it can be expanded easily (suggestions are welcome).

A glaring issue of this approach is that we need to constantly keep
whitelist updated if we use non-standard ocamlPackages elsewhere or even
expose it at the top level since the hydraPlatforms = [] would be
propagated.
---
 pkgs/top-level/ocaml-packages.nix | 54 +++++++++++++++++++++++++++----
 1 file changed, 47 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3a2dd887bb0e..faec90199c2e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1,8 +1,49 @@
 { lib, newScope, pkgs, config }:
 
 let
+  defaultVersion = [ "4" "10" ];
+
   liftJaneStreet = self: super: super.janeStreet // super;
 
+  whitelist = ocamlVersion: [
+    "ocaml"
+    "dune_2"
+    "stog"
+    "google-drive-ocamlfuse"
+    "hol_light"
+    "dune-release"
+    "reason"
+    "bap"
+    "findlib"
+    "ctypes"
+  ] ++ lib.optionals (lib.versionOlder ocamlVersion "4.12") [
+    "dune_1"
+  ];
+
+  # override setting hydraPlatforms = [] for all packages in
+  # ocamlPackages except a few whitelisted ones
+  normalPkgsNoHydra = self: super:
+    let
+      isDefaultVersion = v:
+        lib.take 2 (lib.splitVersion v) == defaultVersion;
+      transformAttr = name: value:
+        let
+          allowedAttrs = whitelist super.ocaml.version;
+        in
+          if lib.elem name allowedAttrs || !lib.isDerivation value
+          then value
+          else value // {
+            meta = (value.meta or {}) // {
+              hydraPlatforms = [];
+            };
+          };
+    in
+      if isDefaultVersion super.ocaml.version
+      then super # default set gets no special treatment
+      else lib.mapAttrs transformAttr super;
+
+  overrides = lib.composeExtensions liftJaneStreet normalPkgsNoHydra;
+
   mkOcamlPackages = ocaml:
     (lib.makeScope newScope (self: with self; (lib.recurseIntoAttrs
   {
@@ -1396,11 +1437,10 @@ let
 
     hol_light = callPackage ../applications/science/logic/hol_light { };
 
-  }))).overrideScope' liftJaneStreet;
-
-in let inherit (pkgs) callPackage; in rec
-{
+  }))).overrideScope' overrides;
 
+in let inherit (pkgs) callPackage; in lib.fix
+(self: {
   ocamlPackages_4_00_1 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.00.1.nix { });
 
   ocamlPackages_4_01_0 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.01.0.nix { });
@@ -1427,7 +1467,7 @@ in let inherit (pkgs) callPackage; in rec
 
   ocamlPackages_4_12 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.12.nix { });
 
-  ocamlPackages_latest = ocamlPackages_4_12;
+  ocamlPackages_latest = self.ocamlPackages_4_12;
 
-  ocamlPackages = ocamlPackages_4_10;
-}
+  ocamlPackages = self."ocamlPackages_${lib.concatStringsSep "_" defaultVersion}";
+})
