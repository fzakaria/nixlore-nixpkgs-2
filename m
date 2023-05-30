From: "hugosenari" <hugosenari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.simpleOptions: function to simplify options declaration
Date: Tue, 30 May 2023 11:37:12 +0000
Message-ID: <234990.patch.844b44d267c5@nixpkgs.nixlore.dev>
In-Reply-To: <234990@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990/commits/844b44d267c5c6454828568d1b690cb078840c56
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change attrsOf by lazyAttrsOf

> I would recommend lazyAttrsOf, which supports more definitions without causing infinite recursion. The only reason to use attrsOf is mkIf, but mkIf does not really add anything to an attrsOf definition, as it is no lazier than optionalAttrs would be in this case, iirc. It is not used as often as attrsOf though, because in many cases it is not necessary, and even if it is, people just give up because the infinite recursion is hard to debug.

by @roberth
---
 lib/simple-options.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/lib/simple-options.nix b/lib/simple-options.nix
index 45bebccc7a74..ed5f2353a677 100644
--- a/lib/simple-options.nix
+++ b/lib/simple-options.nix
@@ -10,7 +10,7 @@
 module:
 let
   inherit (builtins) attrNames concatStringsSep mapAttrs throw trace typeOf;
-  inherit (lib.types) attrsOf listOf submodule;
+  inherit (lib.types) lazyAttrsOf listOf submodule;
   mkOptionW = breadcrumb: optName: optDef:
     let result = lib.mkOption (toOption breadcrumb optName optDef);
     in
@@ -39,11 +39,11 @@ let
       if type ? ${typeAttr}
         then toType type.type else
       if type ? ${attrAttr}
-        then attrsOf   (toType    (breadcrumb ++ [attrAttr]) type."${attrAttr}") else
+        then lazyAttrsOf (toType    (breadcrumb ++ [attrAttr]) type."${attrAttr}") else
       if type ? ${listAttr}
-        then listOf    (toType    (breadcrumb ++ [listAttr]) type."${listAttr}") else
+        then listOf      (toType    (breadcrumb ++ [listAttr]) type."${listAttr}") else
       if type ? ${subMAttr}
-        then submodule (toOptions (breadcrumb ++ [subMAttr]) type."${subMAttr}")
+        then submodule   (toOptions (breadcrumb ++ [subMAttr]) type."${subMAttr}")
       else
         throw ''${concatStringsSep "." breadcrumb} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
     in
@@ -69,11 +69,11 @@ let
       if optDef ? ${typeAttr}
         then optDef else
       if optDef ? ${attrAttr}
-        then removeAttrs optDef [attrAttr] // { type = attrsOf   (toType    (breadcrumb ++ [optName attrAttr]) optDef."${attrAttr}");} else
+        then removeAttrs optDef [attrAttr] // { type = lazyAttrsOf (toType    (breadcrumb ++ [optName attrAttr]) optDef."${attrAttr}");} else
       if optDef ? ${listAttr}
-        then removeAttrs optDef [listAttr] // { type = listOf    (toType    (breadcrumb ++ [optName listAttr]) optDef."${listAttr}");} else
+        then removeAttrs optDef [listAttr] // { type = listOf      (toType    (breadcrumb ++ [optName listAttr]) optDef."${listAttr}");} else
       if optDef ? ${subMAttr}
-        then removeAttrs optDef [subMAttr] // { type = submodule (toOptions (breadcrumb ++ [optName subMAttr]) optDef."${subMAttr}");}
+        then removeAttrs optDef [subMAttr] // { type = submodule   (toOptions (breadcrumb ++ [optName subMAttr]) optDef."${subMAttr}");}
       else
         throw ''${concatStringsSep "." (breadcrumb ++ optName)} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
     in
