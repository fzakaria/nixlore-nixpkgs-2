From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/attrsets: add concatMapAttrsRecursive
Date: Tue, 20 Dec 2022 02:44:24 +0000
Message-ID: <206965.patch.a5d96272cb99@nixpkgs.nixlore.dev>
In-Reply-To: <206965@nixpkgs.nixlore.dev>
References: <206965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206965/commits/a5d96272cb9920e206bedd2e2e6fd16bf05e8c1a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to drop name and just inherit values.

concatMapAttrsRecursive (name: value: { inherit (value) a b; }) { foo = { a = { q = null; }; b = { q = null; }; }; bar = { a = { p = null;  }; b = { p= null; };};}
---
 lib/attrsets.nix | 20 ++++++++++++++++++++
 lib/default.nix  |  2 +-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 4b663db2ce4a..b22f077e71ba 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -125,6 +125,26 @@ rec {
   */
   concatMapAttrs = f: flip pipe [ (mapAttrs f) attrValues (foldl' mergeAttrs { }) ];
 
+  /* Same as concatMapAttrs but merges the attrsets recurisvely.
+
+     Type:
+       concatMapAttrs ::
+         (String -> a -> AttrSet)
+         -> AttrSet
+         -> AttrSet
+
+     Example:
+       concatMapAttrsRecursive
+         (name: value: {
+           inherit (value) a b;
+         })
+         {
+           foo = { a = { q = null; }; b = { q = null; };};
+           bar = { a = { p = null; }; b = { p = null; };};
+          }
+       => { a = { p = null; q = null; }; b = { p = null; q = null; }; }
+  */
+  concatMapAttrsRecursive = f: flip pipe [ (mapAttrs f) attrValues (foldl' recursiveUpdate { }) ];
 
   /* Update or set specific paths of an attribute set.
 
diff --git a/lib/default.nix b/lib/default.nix
index 68e5b8dea1eb..d52b5d7146c1 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -78,7 +78,7 @@ let
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
       filterAttrsRecursive foldAttrs collect nameValuePair mapAttrs
-      mapAttrs' mapAttrsToList concatMapAttrs mapAttrsRecursive mapAttrsRecursiveCond
+      mapAttrs' mapAttrsToList concatMapAttrs concatMapAttrsRecursive mapAttrsRecursive mapAttrsRecursiveCond
       genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting showAttrPath getOutput getBin
