From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib: introduce mapAttrsJump
Date: Sat, 15 May 2021 14:31:10 +0000
Message-ID: <123117.patch.6cfc4720e418@nixpkgs.nixlore.dev>
In-Reply-To: <123117@nixpkgs.nixlore.dev>
References: <123117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123117/commits/6cfc4720e418dd954e8f3461a9eff3dcab91c2e9
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a copy of the function from flake-utils.eachSystem

source: https://github.com/numtide/flake-utils/blob/b543720b25df6ffdfcf9227afafc5b8c1fabfae8/default.nix#L62-L80
---
 lib/attrsets.nix | 29 +++++++++++++++++++++++++++++
 lib/default.nix  |  4 +++-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 5c787940cb0c..135674df2ee2 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -302,6 +302,35 @@ rec {
         in mapAttrs g set;
     in recurse [] set;
 
+  /* Builds a map from <attr>=value to <attr>.<item>=value for each item in
+   * the list.
+   *
+   * This is mainly useful for flake-like structures.
+   *
+   * Type:
+   *   mapAttrsJump ::
+   *     [String] -> (String -> AttrSet) -> AttrSet<String, AttrSet>
+   *
+   * Example:
+   *   mapAttrsJump ["x86_64-linux"] (system: { hello = 42; })
+   *   => { x86_64-linux = { hello = 42; }; }
+   */
+  mapAttrsJump = list: f:
+    let
+      op = attrs: item:
+        let
+          ret = f item;
+          op = attrs: key:
+            attrs //
+            {
+              ${key} = (attrs.${key} or { }) // { ${item} = ret.${key}; };
+            }
+          ;
+        in
+        builtins.foldl' op attrs (builtins.attrNames ret);
+    in
+    builtins.foldl' op { } list;
+
 
   /* Generate an attribute set by mapping a function over a list of
      attribute names.
diff --git a/lib/default.nix b/lib/default.nix
index ccae0bbc3ab4..7ac9fe7628c3 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -79,7 +79,9 @@ let
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting getOutput getBin
       getLib getDev getMan chooseDevOutputs zipWithNames zip
-      recurseIntoAttrs dontRecurseIntoAttrs cartesianProductOfSets;
+      recurseIntoAttrs dontRecurseIntoAttrs cartesianProductOfSets
+      mapAttrsJump
+      ;
     inherit (self.lists) singleton forEach foldr fold foldl foldl' imap0 imap1
       concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range partition zipListsWith zipLists
