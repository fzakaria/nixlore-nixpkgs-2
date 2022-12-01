From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: passdown additional rendereds for key-value generators
Date: Thu, 01 Dec 2022 21:19:43 +0000
Message-ID: <203999.patch.f69fd6d75b3a@nixpkgs.nixlore.dev>
In-Reply-To: <203999@nixpkgs.nixlore.dev>
References: <203999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203999/commits/f69fd6d75b3ae3a5d17bdbd5965c24e7b912f36b
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new renderers that users can set:
- `mkValueStringList`
- `mkValueStringAttrset`
- `mkValueStringFunction`

This enables us to render a `nix.conf` from `self.nixConfig` cleanly:

```nix
lib: lib.generators.toKeyValue {
  mkKeyValue = lib.generators.mkKeyValueDefault {
    mkValueString = lib.generators.mkValueStringDefault {
      mkValueStringList = lib.concatStringsSep " " v;
    };
  } " = ";
}
```
---
 lib/generators.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index b77cca75010f..aa6d8c60dcfb 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -30,11 +30,16 @@ rec {
    * The builtin `toString` function has some strange defaults,
    * suitable for bash scripts but not much else.
    */
-  mkValueStringDefault = {}: v: with builtins;
-    let err = t: v: abort
-          ("generators.mkValueStringDefault: " +
-           "${t} not supported: ${toPretty {} v}");
-    in   if isInt      v then toString v
+  mkValueStringDefault = let
+    err = t: v: abort
+      ("generators.mkValueStringDefault: " +
+       "${t} not supported: ${toPretty {} v}");
+  in {
+    mkValueStringList ? err "lists",
+    mkValueStringAttrset ? err "attrsets",
+    mkValueStringFunction ? err "functions"
+  }: v: with builtins;
+    if isInt           v then toString v
     # convert derivations to store paths
     else if lib.isDerivation v then toString v
     # we default to not quoting strings
@@ -45,11 +50,11 @@ rec {
     else if false ==   v then "false"
     else if null  ==   v then "null"
     # if you have lists you probably want to replace this
-    else if isList     v then err "lists" v
+    else if isList     v then mkValueStringList v
     # same as for lists, might want to replace
-    else if isAttrs    v then err "attrsets" v
+    else if isAttrs    v then mkValueStringAttrset v
     # functions can’t be printed of course
-    else if isFunction v then err "functions" v
+    else if isFunction v then mkValueStringFunction v
     # Floats currently can't be converted to precise strings,
     # condition warning on nix version once this isn't a problem anymore
     # See https://github.com/NixOS/nix/pull/3480
