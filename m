From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib/modules: Simplify inherits
Date: Tue, 20 Oct 2020 11:56:56 +0000
Message-ID: <101139.patch.f8ab5fcd8d15@nixpkgs.nixlore.dev>
In-Reply-To: <101139@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139/commits/f8ab5fcd8d15dd551dfc5c6e34f27a1e92d7b1f6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 66 ++++++++++++++++++++++++-------------------------
 1 file changed, 32 insertions(+), 34 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 37e2e23ec12d..6c4a8f7b3247 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1,53 +1,51 @@
 { lib }:
 
 let
-  inherit (lib.attrsets)
-    mapAttrsRecursiveCond
-    ;
-  inherit (lib.lists)
-    any all concatLists concatMap
-    count filter findFirst foldl foldl'
-    head imap1 length optional
-    reverseList sort
-    ;
-  inherit (lib.options)
-    isOption
-    mkOption
-    showDefs
-    showFiles
-    showOption
-    unknownModule
-    ;
-  inherit (lib.attrsets)
+  inherit (lib)
+    all
+    any
     attrByPath
     attrNames
     catAttrs
+    concatLists
+    concatMap
+    count
+    elem
+    filter
+    findFirst
+    flip
+    foldl
+    foldl'
     getAttrFromPath
+    head
+    id
+    imap1
+    isAttrs
+    isBool
+    isFunction
+    isString
+    length
     mapAttrs
     mapAttrsToList
+    mapAttrsRecursiveCond
+    min
+    optional
     optionalAttrs
+    optionalString
     recursiveUpdate
+    reverseList sort
     setAttrByPath
     toList
-    ;
-  inherit (lib.types)
     types
-    ;
-  inherit (lib.trivial)
-    flip
-    id
-    isBool
-    isFunction
-    isString
-    min
     warn
     ;
-  inherit (lib.strings)
-    optionalString
-    ;
-  inherit (lib)
-    elem
-    isAttrs
+  inherit (lib.options)
+    isOption
+    mkOption
+    showDefs
+    showFiles
+    showOption
+    unknownModule
     ;
 in
 
