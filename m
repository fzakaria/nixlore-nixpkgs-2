From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/types: Introduce types.orderOf
Date: Mon, 07 Sep 2020 19:45:14 +0000
Message-ID: <97392.patch.444b78fed474@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392/commits/444b78fed474140593a7bfd73b834a0d5e45470d
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 17e7a939fe3d..9a187b77c663 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -302,6 +302,35 @@ rec {
       functor = (defaultFunctor name) // { wrapped = elemType; };
     };
 
+
+    orderOf = {
+      before ? a: b: false,
+      elemType
+    }: mkOptionType rec {
+      name = "orderOf";
+      description = "ordered entries of ${elemType.description}s";
+      check = elemType.check;
+      merge = loc: defs:
+        let
+          nodeAttributes = (attrsOf elemType).merge loc defs;
+          entries = mapAttrsToList nameValuePair nodeAttributes;
+          sortedEntries = toposort before entries;
+          cycleError =
+            let showCycle = cycle: concatMapStringsSep " -> " (x: x.name) (reverseList (cycle ++ [ (head cycle) ]));
+            in throw "Cycle detected when trying to order option `${showOption loc}': ${showCycle sortedEntries.cycle}";
+        in if sortedEntries ? result then map (v: v.value) sortedEntries.result else cycleError;
+      getSubOptions = elemType.getSubOptions;
+      getSubModules = elemType.getSubModules;
+      substSubModules = m: orderOf { inherit before; elemType = elemType.substSubModules m; };
+      functor = defaultFunctor name // {
+        payload = { inherit before elemType; };
+        binOp = lhs: rhs: {
+          before = a: b: lhs.before a b || rhs.before a b;
+          elemType = lhs.elemType.typeMerge rhs.elemType.functor;
+        };
+      };
+    };
+
     # A version of attrsOf that's lazy in its values at the expense of
     # conditional definitions not working properly. E.g. defining a value with
     # `foo.attr = mkIf false 10`, then `foo ? attr == true`, whereas with
