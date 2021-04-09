From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib/formats: support top level INI keys
Date: Fri, 09 Apr 2021 20:05:15 +0000
Message-ID: <118925.patch.9102cbdd25df@nixpkgs.nixlore.dev>
In-Reply-To: <118925@nixpkgs.nixlore.dev>
References: <118925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118925/commits/9102cbdd25df2b1540f6510f1144f6187b584f47
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib/generators: support top level keys in toINI

Many packages using INI as their configuration format allow top-level
keys that don't belong to a section before the first section, for
example gmnisrv and foot. However lib.generators.toINI and
pkgs.formats.ini don't support this currently. This commit introduces
support for this.

All keys in the attribute set passed are considered as top-level entries
if they are not attribute sets (that is don't represent a section).
Introducing a switch for turning this behavior on or off doesn't seem
necessary as there is no valid representation for such values in the
input attribute set for the use case without top-level attributes.

Now such things are possible:

```nix
lib.generators.toINI {} {
  foo = 13;
  bar = {
    baz = 12;
    hello = "world";
  };
} == ''
  foo=13
  [bar]
  baz=12
  hello=world
''
```

Thanks to Ben Sima for cleaning up and porting a snippet I had for
proper nixpkgs!

Co-authored-by: Ben Sima <ben@bsima.me>
---
 lib/generators.nix        | 12 ++++++++++--
 lib/tests/misc.nix        | 16 +++++++++++++++-
 pkgs/pkgs-lib/formats.nix |  4 +++-
 3 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index c8144db50ac8..aa66cb8a5022 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -92,10 +92,13 @@ rec {
    * attrset of sections to an attrset of key-value pairs.
    *
    * generators.toINI {} {
+   *   toplevel = "value";
    *   foo = { hi = "${pkgs.hello}"; ciao = "bar"; };
    *   baz = { "also, integers" = 42; };
    * }
    *
+   *> toplevel=value
+   *>
    *> [baz]
    *> also, integers=42
    *>
@@ -106,7 +109,7 @@ rec {
    * The mk* configuration attributes can generically change
    * the way sections and key-value strings are generated.
    *
-   * For more examples see the test cases in ./tests.nix.
+   * For more examples see the test cases in ./tests/misc.nix.
    */
   toINI = {
     # apply transformations (e.g. escapes) to section names
@@ -117,6 +120,9 @@ rec {
     listsAsDuplicateKeys ? false
   }: attrsOfAttrs:
     let
+        isSection = builtins.isAttrs;
+        topLevel = lib.filterAttrs (_: v: !(isSection v)) attrsOfAttrs;
+        sections = lib.filterAttrs (_: v: isSection v) attrsOfAttrs;
         # map function to string for each key val
         mapAttrsToStringsSep = sep: mapFn: attrs:
           libStr.concatStringsSep sep
@@ -125,8 +131,10 @@ rec {
           [${mkSectionName sectName}]
         '' + toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; } sectValues;
     in
+      # construct toplevel keys
+      toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; } topLevel
       # map input to ini sections
-      mapAttrsToStringsSep "\n" mkSection attrsOfAttrs;
+      + mapAttrsToStringsSep "\n" mkSection sections;
 
   /* Generate a git-config file from an attrset.
    *
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0d249968402d..54096d2f220d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -410,8 +410,10 @@ runTests {
   };
 
   testToINIDuplicateKeys = {
-    expr = generators.toINI { listsAsDuplicateKeys = true; } { foo.bar = true; baz.qux = [ 1 false ]; };
+    expr = generators.toINI { listsAsDuplicateKeys = true; } { top = [ 3 5 ]; foo.bar = true; baz.qux = [ 1 false ]; };
     expected = ''
+      top=3
+      top=5
       [baz]
       qux=1
       qux=false
@@ -456,6 +458,18 @@ runTests {
     '';
   };
 
+  testToINIToplevelKeys = {
+    expr = generators.toINI {} {
+      "toplevel" = "bar";
+      "foo" = { "bar" = "baz"; };
+    };
+    expected = ''
+      toplevel=bar
+      [foo]
+      bar=baz
+    '';
+  };
+
   /* right now only invocation check */
   testToJSONSimple =
     let val = {
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 14589f8ecdc3..bb0522aa787f 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -77,7 +77,9 @@ rec {
         else
           singleIniAtom;
 
-    in attrsOf (attrsOf iniAtom);
+    in attrsOf (either iniAtom (attrsOf iniAtom)) // {
+      description = "attribute set of either top-level ${iniAtom.description} or attribute sets of ${iniAtom.description} (INI sections)";
+    };
 
     generate = name: value: pkgs.writeText name (lib.generators.toINI args value);
 
