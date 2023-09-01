From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add attrsToList
Date: Fri, 01 Sep 2023 12:47:01 +0000
Message-ID: <252771.patch.2e5a18a40575@nixpkgs.nixlore.dev>
In-Reply-To: <252771@nixpkgs.nixlore.dev>
References: <252771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252771/commits/2e5a18a40575b12d108b805527004a582a3a545e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 13 +++++++++++++
 lib/default.nix  |  2 +-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 77e36d3271f76..04ce7b7bce85d 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -261,6 +261,19 @@ rec {
   */
   attrValues = builtins.attrValues or (attrs: attrVals (attrNames attrs) attrs);
 
+  /* Return an list of key-value pairs (attribute sets with `name` and `value` attributes) representing the attributes in an attribute set.
+
+     Example:
+     attrsToList { a = 3; b = null; }
+     => [ { name = "a"; value = 3; } { name = "b"; value = null; } ]
+
+     Type:
+       attrsToList :: AttrSet -> [{ name :: String; value :: Any; }]
+
+  */
+  attrsToList = attrs:
+    map (name: { inherit name; value = attrs.${name}; }) (builtins.attrNames attrs);
+
 
   /* Given a set of attribute names, return the set of the corresponding
      attributes from the given set.
diff --git a/lib/default.nix b/lib/default.nix
index 509636452b2b5..85c0bafeecf56 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -78,7 +78,7 @@ let
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
-      getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
+      getAttrFromPath attrVals attrValues attrsToList getAttrs catAttrs filterAttrs
       filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList concatMapAttrs mapAttrsRecursive mapAttrsRecursiveCond
       genAttrs isDerivation toDerivation optionalAttrs
