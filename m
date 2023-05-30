From: "hugosenari" <hugosenari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lib.simpleOptions: function to simplify options declaration
Date: Tue, 30 May 2023 11:37:13 +0000
Message-ID: <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
In-Reply-To: <234990@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990/commits/392f095b4c34cd9ca70de88cd82669eb1dc9ab08
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix type.{typeAttr} and otpDfe.{typeAttr} where typeAttr != "type" bug
---
 lib/simple-options.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/lib/simple-options.nix b/lib/simple-options.nix
index ed5f2353a677..0ab09435d409 100644
--- a/lib/simple-options.nix
+++ b/lib/simple-options.nix
@@ -37,15 +37,14 @@ let
       if type ? _type
         then type else
       if type ? ${typeAttr}
-        then toType type.type else
+        then              toType    (breadcrumb ++ [typeAttr]) type.${typeAttr}    else
       if type ? ${attrAttr}
-        then lazyAttrsOf (toType    (breadcrumb ++ [attrAttr]) type."${attrAttr}") else
+        then lazyAttrsOf (toType    (breadcrumb ++ [attrAttr]) type.${attrAttr}) else
       if type ? ${listAttr}
-        then listOf      (toType    (breadcrumb ++ [listAttr]) type."${listAttr}") else
+        then listOf      (toType    (breadcrumb ++ [listAttr]) type.${listAttr}) else
       if type ? ${subMAttr}
-        then submodule   (toOptions (breadcrumb ++ [subMAttr]) type."${subMAttr}")
-      else
-        throw ''${concatStringsSep "." breadcrumb} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
+        then submodule   (toOptions (breadcrumb ++ [subMAttr]) type.${subMAttr}) else
+      throw ''${concatStringsSep "." breadcrumb} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
     in
       if debug then
         trace ''
@@ -67,15 +66,14 @@ let
       if typeOf optDef     != "set"
         then throw ''optDef must be a attrset, instead it is a ${typeOf optDef}, breadcrumb: ${concatStringsSep "." breadcrumb}, optName: ${optName}'' else
       if optDef ? ${typeAttr}
-        then optDef else
+        then removeAttrs optDef [typeAttr] // { type = optDef.${typeAttr}; } else
       if optDef ? ${attrAttr}
-        then removeAttrs optDef [attrAttr] // { type = lazyAttrsOf (toType    (breadcrumb ++ [optName attrAttr]) optDef."${attrAttr}");} else
+        then removeAttrs optDef [attrAttr] // { type = lazyAttrsOf (toType    (breadcrumb ++ [optName attrAttr]) optDef.${attrAttr});} else
       if optDef ? ${listAttr}
-        then removeAttrs optDef [listAttr] // { type = listOf      (toType    (breadcrumb ++ [optName listAttr]) optDef."${listAttr}");} else
+        then removeAttrs optDef [listAttr] // { type = listOf      (toType    (breadcrumb ++ [optName listAttr]) optDef.${listAttr});} else
       if optDef ? ${subMAttr}
-        then removeAttrs optDef [subMAttr] // { type = submodule   (toOptions (breadcrumb ++ [optName subMAttr]) optDef."${subMAttr}");}
-      else
-        throw ''${concatStringsSep "." (breadcrumb ++ optName)} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
+        then removeAttrs optDef [subMAttr] // { type = submodule   (toOptions (breadcrumb ++ [optName subMAttr]) optDef.${subMAttr});} else
+      throw ''${concatStringsSep "." (breadcrumb ++ optName)} has no attr _type|${typeAttr}|${attrAttr}|${listAttr}|${subMAttr}'';
     in
       if debug then
         trace ''
