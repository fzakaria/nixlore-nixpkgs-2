From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib/types: fix laziness in `enum*`
Date: Thu, 03 Aug 2023 09:41:52 +0000
Message-ID: <246939.patch.3047ef8d7558@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939/commits/3047ef8d755801e49d6fe98f4e2e455c39ee8560
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5fc7a186fd44..837a130ecc0e 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -826,14 +826,14 @@ rec {
 
     # A value from a set of allowed ones.
     enum = values:
-      assert lib.assertMsg (isList values)
-        "enum: `values` must be a list: ${toPretty {} values}";
+      #assert lib.assertMsg (isList values)
+      #  "enum: `values` must be a list: ${toPretty {} values}";
       enumWith (map (v: nameValuePair v v) (lib.unique values));
 
     # A type that takes one attribute name of the attrset `attrs` and maps it to it's value
     enumAttrs = attrs:
-      assert lib.assertMsg (isAttrs attrs)
-        "enumAttrs: `attrs` must be an attribute set: ${toPretty {} attrs}";
+      #assert lib.assertMsg (isAttrs attrs)
+      #  "enumAttrs: `attrs` must be an attribute set: ${toPretty {} attrs}";
       enumWith (mapAttrsToList nameValuePair attrs);
 
     # A type that takes one value of attribute `name` from any attribute set
@@ -852,12 +852,12 @@ rec {
           then show v.name
           else "${show v.name}(${show v.value})";
       in
-      assert lib.assertMsg (isList mapping)
-        "enumWith: Mapping must be a list: ${toPretty {} mapping}";
-      assert lib.assertMsg (all (v: v ? name && v ? value) mapping)
-        "enumWith: Some of the mappings missing `name` or `value` attribute: ${toPretty {} mapping}";
-      assert lib.assertMsg (names == lib.unique names)
-        "enumWith: Some of the mappings are duplicated: ${toPretty {} mapping}";
+      #assert lib.assertMsg (isList mapping)
+      #  "enumWith: Mapping must be a list: ${toPretty {} mapping}";
+      #assert lib.assertMsg (all (v: v ? name && v ? value) mapping)
+      #  "enumWith: Some of the mappings missing `name` or `value` attribute: ${toPretty {} mapping}";
+      #assert lib.assertMsg (names == lib.unique names)
+      #  "enumWith: Some of the mappings are duplicated: ${toPretty {} mapping}";
       mkOptionType rec {
         name = "enumWith";
         description =
