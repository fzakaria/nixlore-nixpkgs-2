From: "hugosenari" <hugosenari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib.simpleOptions: function to simplify options declaration
Date: Tue, 30 May 2023 11:37:11 +0000
Message-ID: <234990.patch.16224d3e799b@nixpkgs.nixlore.dev>
In-Reply-To: <234990@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990/commits/16224d3e799bd5dd2509fed1c5ab59b5fdc89aa2
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove hasAttr calls

> This is also a micro-optimization: fewer function calls.
> I find this more readable, and it avoids function calls.

by @roberth
---
 lib/simple-options.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/lib/simple-options.nix b/lib/simple-options.nix
index b1a1fa9bc4c2..45bebccc7a74 100644
--- a/lib/simple-options.nix
+++ b/lib/simple-options.nix
@@ -9,7 +9,7 @@
 }:
 module:
 let
-  inherit (builtins) attrNames concatStringsSep hasAttr mapAttrs throw trace typeOf;
+  inherit (builtins) attrNames concatStringsSep mapAttrs throw trace typeOf;
   inherit (lib.types) attrsOf listOf submodule;
   mkOptionW = breadcrumb: optName: optDef:
     let result = lib.mkOption (toOption breadcrumb optName optDef);
@@ -34,15 +34,15 @@ let
         then throw ''breadcrumb must be a list, instead it is a ${typeOf breadcrumb}'' else
       if typeOf type       != "set"
         then throw ''type must be a attrset, instead it is a ${typeOf type}, breadcrumb: ${concatStringsSep "." breadcrumb}'' else
-      if hasAttr "_type" type
+      if type ? _type
         then type else
-      if hasAttr typeAttr type
+      if type ? ${typeAttr}
         then toType type.type else
-      if hasAttr attrAttr type
+      if type ? ${attrAttr}
         then attrsOf   (toType    (breadcrumb ++ [attrAttr]) type."${attrAttr}") else
-      if hasAttr listAttr type
+      if type ? ${listAttr}
         then listOf    (toType    (breadcrumb ++ [listAttr]) type."${listAttr}") else
-      if hasAttr subMAttr type
+      if type ? ${subMAttr}
         then submodule (toOptions (breadcrumb ++ [subMAttr]) type."${subMAttr}")
       else
         throw ''${concatStringsSep "." breadcrumb} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
@@ -66,13 +66,13 @@ let
         then throw ''optName must be a string, instead it is a ${typeOf optName}, breadcrumb: ${concatStringsSep "." breadcrumb}'' else
       if typeOf optDef     != "set"
         then throw ''optDef must be a attrset, instead it is a ${typeOf optDef}, breadcrumb: ${concatStringsSep "." breadcrumb}, optName: ${optName}'' else
-      if hasAttr typeAttr optDef
+      if optDef ? ${typeAttr}
         then optDef else
-      if hasAttr attrAttr optDef
+      if optDef ? ${attrAttr}
         then removeAttrs optDef [attrAttr] // { type = attrsOf   (toType    (breadcrumb ++ [optName attrAttr]) optDef."${attrAttr}");} else
-      if hasAttr listAttr optDef
+      if optDef ? ${listAttr}
         then removeAttrs optDef [listAttr] // { type = listOf    (toType    (breadcrumb ++ [optName listAttr]) optDef."${listAttr}");} else
-      if hasAttr subMAttr optDef
+      if optDef ? ${subMAttr}
         then removeAttrs optDef [subMAttr] // { type = submodule (toOptions (breadcrumb ++ [optName subMAttr]) optDef."${subMAttr}");}
       else
         throw ''${concatStringsSep "." (breadcrumb ++ optName)} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
