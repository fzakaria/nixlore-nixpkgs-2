From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib/types: fix laziness 2
Date: Thu, 03 Aug 2023 09:41:54 +0000
Message-ID: <246939.patch.b3d06e4fabf8@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939/commits/b3d06e4fabf8d9caa04e40569e13522a09f1028f
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 8338580e52d8..b4657bdb2b08 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -828,16 +828,28 @@ rec {
 
     # A value from a set of allowed ones.
     enum = values:
-      if (! isList values) # Keep laziness
-      then throw "enum: `values` is not a list: ${builtins.typeOf values}: ${toPretty {} values}"
-      else enumWith (map (v: keyValuePair v v) values);
+      let
+        type = enumWith (map (v: keyValuePair v v) values);
+      in
+      type // {
+        check =
+          assert lib.assertMsg (isList values)
+            "enum: `values` is not a list: ${builtins.typeOf values}: ${toPretty {} values}";
+          type.check;
+      };
 
     # A type that accepts the attribute names of `attrs`,
     # and returns an option value that corresponds to the attribute value
     enumAttrs = attrs:
-      if (! isAttrs attrs) # Keep laziness
-      then throw "enumAttrs: `attrs` must be an attribute set: ${toPretty {} attrs}"
-      else enumWith (mapAttrsToList keyValuePair attrs);
+      let
+        type = enumWith (mapAttrsToList keyValuePair attrs);
+      in
+      type // {
+        check =
+          assert lib.assertMsg (isAttrs attrs)
+            "enumAttrs: `attrs` must be an attribute set: ${toPretty {} attrs}";
+          type.check;
+      };
 
     # A type that accepts the attribute `key` of attribute sets in list `keyValues`,
     # and returns an option value that corresponds to the attribute `value`,
