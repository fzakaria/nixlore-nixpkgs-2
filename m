From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 00:45:38 +0000
Message-ID: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
In-Reply-To: <145296@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296/commits/4cf12f72b6e9fc1e9f003b23d3a5a0dfe5b186fd
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 doc/doc-support/lib-function-docs.nix |  1 +
 doc/functions/library.xml             |  2 +
 lib/default.nix                       |  1 +
 lib/orphans.nix                       | 97 +++++++++++++++++++++++++++
 4 files changed, 101 insertions(+)
 create mode 100644 lib/orphans.nix

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index f6d613cac0b6..2acf30f364d7 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -23,5 +23,6 @@ with pkgs; stdenv.mkDerivation {
     docgen debug 'Debugging functions'
     docgen options 'NixOS / nixpkgs option handling'
     docgen sources 'Source filtering functions'
+    docgen orphans 'Package maintainer utilities'
   '';
 }
diff --git a/doc/functions/library.xml b/doc/functions/library.xml
index 21bcf5b88c9d..85462e5844ae 100644
--- a/doc/functions/library.xml
+++ b/doc/functions/library.xml
@@ -27,4 +27,6 @@
  <xi:include href="./library/generated/options.xml" />
 
  <xi:include href="./library/generated/sources.xml" />
+
+ <xi:include href="./library/generated/orphans.xml" />
 </section>
diff --git a/lib/default.nix b/lib/default.nix
index 5a85c5421172..eb44f7ebf84e 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -24,6 +24,7 @@ let
     # packaging
     customisation = callLibs ./customisation.nix;
     maintainers = import ../maintainers/maintainer-list.nix;
+    orphans = callLibs ./orphans.nix;
     teams = callLibs ../maintainers/team-list.nix;
     meta = callLibs ./meta.nix;
     sources = callLibs ./sources.nix;
diff --git a/lib/orphans.nix b/lib/orphans.nix
new file mode 100644
index 000000000000..cde99a01a124
--- /dev/null
+++ b/lib/orphans.nix
@@ -0,0 +1,97 @@
+{ lib }:
+let
+  inherit (builtins)
+    attrValues
+    concatStringsSep
+    length
+    mapAttrs
+    tryEval
+    isAttrs
+  ;
+  inherit (lib)
+    any
+    flatten
+    isDerivation
+    optional
+    types
+    concatLists
+    mapAttrsToList
+  ;
+  isAttr = types.attrs.check;
+in
+rec {
+  /* Return a list of maintainers from a package, empty list if inaccessible.
+
+     Example:
+       listMaintainers pkgs.foo
+       => [ { name = "Foo Bar"; email = "name@domain.com"; github = "foo"; } ]
+       listMaintainers pkgs.bar
+       => [ ]
+       listMaintainers {}
+       => error: listMaintainers must receive a package
+  */
+  listMaintainers =
+  # Must be a package
+  p:
+    if isDerivation p then
+      p.meta.maintainers or []
+    else
+      throw "listMaintainers must receive a package"
+  ;
+
+  /* Returns if a package has a maintainer (i.e.: not orphan).
+
+     Example:
+       hasMaintainer pkgs.foo
+       => true
+       hasMaintainer pkgs.bar
+       => false
+       hasMaintainer {}
+       => error: listMaintainers must receive a package
+  */
+  hasMaintainer =
+  # Must be a package
+  p:
+    (listMaintainers p) != [];
+
+  /* Returns a list of addresses from the node attrset/package of orphan packages.
+
+     It works recursively, so theorically you can find unmaintained packages in the whole nixpkgs.
+     However, evaluation errors halt the execution, and these type of errors can't be caught by builtins.tryEval.
+     So prefer to use it in smaller package sets you might be interested.
+
+     Example:
+       listOrphans { node = pkgs; }
+       => [ "bar" ]
+       listOrphans { node = pkgs; minMaintainers = 2; }
+       => [ "foo" "bar" ]
+       listOrphans { node = pkgs; minMaintainers = 2; recur = [ "pkgs" ]; }
+       => [ [ "pkgs" "foo" ] [ "pkgs" "bar" ] ]
+  */
+  listOrphans =
+    {
+    # The packages
+    packages,
+    # Maximum recursion depth.
+    maxDepth ? 20,
+    # The minimum maintainer amount necessary to not put the package on the return list.
+    minMaintainers ? 1
+  }:
+    let
+      go = path: maxDepth: packages:
+        let
+          fun = name: value:
+            let
+              result = tryEval value;
+              path' = path ++ [ name ];
+            in
+            if ! result.success then []
+            else if ! isAttrs result.value then []
+            else if isDerivation result.value then
+              optional (length (listMaintainers result.value) < minMaintainers) path'
+            else if ! (result.value.recurseForDerivations or false) then []
+            else go path' (maxDepth - 1) result.value;
+        in if maxDepth <= 0 then []
+        else concatLists (mapAttrsToList fun packages);
+    in go [] maxDepth packages;
+}
