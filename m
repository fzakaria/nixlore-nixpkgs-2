From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] types.attrs: merge non-conflicting values only
Date: Wed, 05 Jan 2022 11:05:42 +0000
Message-ID: <153588.patch.c789f2010565@nixpkgs.nixlore.dev>
In-Reply-To: <153588@nixpkgs.nixlore.dev>
References: <153588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153588/commits/c789f201056576d1645da317eef6600f9d98ac38
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix                                | 11 +++++++++++
 lib/tests/modules.sh                           |  4 ++++
 lib/tests/modules/declare-attrs.nix            |  5 +++++
 lib/tests/modules/define-conflicting-attrs.nix |  7 +++++++
 lib/tests/modules/define-merging-attrs.nix     |  7 +++++++
 lib/types.nix                                  |  3 ++-
 6 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/declare-attrs.nix
 create mode 100644 lib/tests/modules/define-conflicting-attrs.nix
 create mode 100644 lib/tests/modules/define-merging-attrs.nix

diff --git a/lib/options.nix b/lib/options.nix
index 5d52f065af08..df253cd89074 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -27,6 +27,7 @@ let
     ;
   inherit (lib.attrsets)
     optionalAttrs
+    recursiveUpdateUntil
     ;
   inherit (lib.strings)
     concatMapStrings
@@ -147,6 +148,16 @@ rec {
       else
         first) (head defs) (tail defs)).value;
 
+  /* Merge attribute sets of non-conflicting values. */
+  mergeAttrSetOptions = loc: defs:
+    foldl' (val: def: recursiveUpdateUntil (path: lhs: rhs:
+      if isAttrs lhs && isAttrs rhs then
+        false
+      else if lhs != rhs then
+        throw ''The option `${showOption loc}' has conflicting definition values in '${concatStringsSep "." path}':${showFiles (getFiles defs)}.''
+      else
+        true) val def.value) {} defs;
+
   /* Extracts values of all "value" keys of the given list.
 
      Type: getValues :: [ { value :: a } ] -> [a]
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 590937da5b8f..da14903309c3 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -279,6 +279,10 @@ checkConfigError 'A definition for option .fun.\[function body\]. is not of type
 checkConfigOutput '^"b a"$' config.result ./functionTo/list-order.nix
 checkConfigOutput '^"a c"$' config.result ./functionTo/merging-attrs.nix
 
+## types.attrs
+checkConfigError 'The option .* has conflicting definition values in .*foo.bar.*' config.value.foo.bar ./define-conflicting-attrs.nix
+checkConfigOutput '^42$' config.value.foo.baz ./define-merging-attrs.nix
+
 # moduleType
 checkConfigOutput '^"a b"$' config.resultFoo ./declare-variants.nix ./define-variant.nix
 checkConfigOutput '^"a y z"$' config.resultFooBar ./declare-variants.nix ./define-variant.nix
diff --git a/lib/tests/modules/declare-attrs.nix b/lib/tests/modules/declare-attrs.nix
new file mode 100644
index 000000000000..e3bcbc9fe4c1
--- /dev/null
+++ b/lib/tests/modules/declare-attrs.nix
@@ -0,0 +1,5 @@
+{ lib, ... }: {
+  options.value = lib.mkOption {
+    type = lib.types.attrs;
+  };
+}
diff --git a/lib/tests/modules/define-conflicting-attrs.nix b/lib/tests/modules/define-conflicting-attrs.nix
new file mode 100644
index 000000000000..286d7ac6a0ce
--- /dev/null
+++ b/lib/tests/modules/define-conflicting-attrs.nix
@@ -0,0 +1,7 @@
+{
+  imports = [
+    ./declare-attrs.nix
+    { value = { foo = { bar = false; }; }; }
+    { value = { foo = { bar = true; }; }; }
+  ];
+}
diff --git a/lib/tests/modules/define-merging-attrs.nix b/lib/tests/modules/define-merging-attrs.nix
new file mode 100644
index 000000000000..c3fe8092e5e0
--- /dev/null
+++ b/lib/tests/modules/define-merging-attrs.nix
@@ -0,0 +1,7 @@
+{
+  imports = [
+    ./declare-attrs.nix
+    { value = { foo = { bar = true; }; }; }
+    { value = { foo = { bar = true; baz = 42; }; }; }
+  ];
+}
diff --git a/lib/types.nix b/lib/types.nix
index 244cbb6b5354..57454fcc304c 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -48,6 +48,7 @@ let
     mergeDefaultOption
     mergeEqualOption
     mergeOneOption
+    mergeAttrSetOptions
     showFiles
     showOption
     ;
@@ -340,7 +341,7 @@ rec {
       name = "attrs";
       description = "attribute set";
       check = isAttrs;
-      merge = loc: foldl' (res: def: res // def.value) {};
+      merge = mergeAttrSetOptions;
       emptyValue = { value = {}; };
     };
 
