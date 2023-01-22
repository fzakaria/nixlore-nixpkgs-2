From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/attrsets.nix: add intersectPatterns
Date: Sun, 22 Jan 2023 23:25:34 +0000
Message-ID: <212188.patch.d7465f67db23@nixpkgs.nixlore.dev>
In-Reply-To: <212188@nixpkgs.nixlore.dev>
References: <212188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212188/commits/d7465f67db233cdf26ed21f2e032d102b9c25c6c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 0335146e2a6b..04e32c3636cd 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -840,6 +840,33 @@ rec {
     ) [pattern attrs]));
 
 
+  /* Pattern intersection.  Specifically, the following is true
+     if it does not `throw`:
+
+     forall patternList,
+     forall arg,
+         matchAttrs (intersectPatterns patternList) arg
+      == all (matchAttrs patternList) arg
+
+     Type:
+       intersectPatterns :: [ AttrSet ] -> AttrSet
+   */
+  intersectPatterns = let
+    inherit (lib) any unique isFunction elem;
+    inherit (lib.strings) concatStringsSep;
+    mergeLeaves = path: list:
+      let list' = unique list; in
+      # avoid introducing any new dependencies on function equality
+      assert any isFunction list -> throw "function found in pattern list at path '${concatStringsSep "." path}'";
+      assert length list == 0 -> throw "this should not happen; path '${concatStringsSep "." path}'";
+      assert length list' != 1 -> throw "disjoint patterns intersected at path '${concatStringsSep "." path}', values=${builtins.toString list'}";
+      elemAt list' 0;
+    intersectPatterns' = path: list:
+      if       !(any isAttrs list) then mergeLeaves path list
+      else if    all isAttrs list  then mapAttrs (k: v: intersectPatterns' (path++[k]) v) (zipAttrs list)
+      else throw "mix of attrsets and non-attrsets at path '${concatStringsSep "." path}', values = ${concatStringsSep "\n" (map builtins.toJSON list)}";
+  in list: (intersectPatterns' [] list);
+
   /* Override only the attributes that are already present in the old set
     useful for deep-overriding.
 
