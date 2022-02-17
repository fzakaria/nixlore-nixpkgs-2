From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: Introduce types.unconditional
Date: Thu, 17 Feb 2022 17:41:30 +0000
Message-ID: <160491.patch.c66b032a53d7@nixpkgs.nixlore.dev>
In-Reply-To: <160491@nixpkgs.nixlore.dev>
References: <160491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160491/commits/c66b032a53d7cef94eb0a67139828a4bbd0f1d66
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows replacing `types.lazyAttrsOf elemType` with `types.attrsOf
(types.unconditional elemType)`. Also works with lists: `types.listOf
(types.unconditional elemType)`.
---
 lib/modules.nix                               | 10 ++++-
 lib/tests/modules.sh                          | 10 +++++
 lib/tests/modules/unconditional.nix           | 39 +++++++++++++++++++
 lib/types.nix                                 | 34 +++++-----------
 .../development/option-types.section.md       | 13 +++++++
 .../development/option-types.section.xml      | 25 ++++++++++++
 6 files changed, 104 insertions(+), 27 deletions(-)
 create mode 100644 lib/tests/modules/unconditional.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index f1125aca0a35..73cd9e756d38 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -645,16 +645,22 @@ rec {
 
     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
     mergedValue =
-      if isDefined then
+      if defsFinal != [] then
         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
         else let allInvalid = filter (def: ! type.check def.value) defsFinal;
         in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
+      # If there are no definitions, but the type is unconditional, we allow
+      # defaulting to its emptyValue if there is one
+      else if ! (type.conditional or true) && type.emptyValue ? value then
+        type.emptyValue.value
       else
         # (nixos-option detects this specific error message and gives it special
         # handling.  If changed here, please change it there too.)
         throw "The option `${showOption loc}' is used but not defined.";
 
-    isDefined = defsFinal != [];
+    # Note: We use `or true` in case `lib.types` from an older nixpkgs version
+    # that doesn't set `conditional` is used. Avoids some trouble down the road
+    isDefined = type.conditional or true -> defsFinal != [];
 
     optionalValue =
       if isDefined then { value = mergedValue; }
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 590937da5b8f..c2d9e0e2da2e 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -284,6 +284,16 @@ checkConfigOutput '^"a b"$' config.resultFoo ./declare-variants.nix ./define-var
 checkConfigOutput '^"a y z"$' config.resultFooBar ./declare-variants.nix ./define-variant.nix
 checkConfigOutput '^"a b c"$' config.resultFooFoo ./declare-variants.nix ./define-variant.nix
 
+## types.unconditional
+checkConfigOutput "10" config.ifTrue ./unconditional.nix
+checkConfigError "The option .ifFalse. is used but not defined." config.ifFalse ./unconditional.nix
+checkConfigOutput "10" config.attrsIfTrue.foo ./unconditional.nix
+checkConfigError "The option .attrsIfFalse.foo. is used but not defined." config.attrsIfFalse.foo ./unconditional.nix
+checkConfigOutput "[ \"foo\" ]" config.attrKeys ./unconditional.nix
+checkConfigOutput "10" config.listIfTrue.0 ./unconditional.nix
+checkConfigError "The option .listIfFalse.\[definition 1-entry 1\]. is used but not defined." config.listIfFalse.0 ./unconditional.nix
+checkConfigOutput "1" config.listLength ./unconditional.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/unconditional.nix b/lib/tests/modules/unconditional.nix
new file mode 100644
index 000000000000..4434cf33705a
--- /dev/null
+++ b/lib/tests/modules/unconditional.nix
@@ -0,0 +1,39 @@
+{ lib, config, ... }: {
+
+  options = {
+    ifTrue = lib.mkOption {
+      type = lib.types.unconditional lib.types.int;
+    };
+    ifFalse = lib.mkOption {
+      type = lib.types.unconditional lib.types.int;
+    };
+    attrsIfTrue = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.unconditional lib.types.int);
+    };
+    attrsIfFalse = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.unconditional lib.types.int);
+    };
+    attrKeys = lib.mkOption {
+      default = lib.attrNames config.attrsIfFalse;
+    };
+    listIfTrue = lib.mkOption {
+      type = lib.types.listOf (lib.types.unconditional lib.types.int);
+    };
+    listIfFalse = lib.mkOption {
+      type = lib.types.listOf (lib.types.unconditional lib.types.int);
+    };
+    listLength = lib.mkOption {
+      default = lib.length config.listIfFalse;
+    };
+  };
+
+  config = {
+    ifTrue = lib.mkIf true 10;
+    ifFalse = lib.mkIf false 10;
+    attrsIfTrue.foo = lib.mkIf true 10;
+    attrsIfFalse.foo = lib.mkIf false 10;
+    listIfTrue = [ (lib.mkIf true 10) ];
+    listIfFalse = [ (lib.mkIf false 10) ];
+  };
+
+}
diff --git a/lib/types.nix b/lib/types.nix
index f2f9b2bca985..fdecf66898a5 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -151,9 +151,12 @@ rec {
       # issue deprecation warnings recursively. Can also be used to reuse
       # nested types
       nestedTypes ? {}
+      # Whether `mkIf` assignments can cause the definiton to be optional in
+      # the parent option. If `processed` is false, this is implicitly false too
+    , conditional ? true
     }:
     { _type = "option-type";
-      inherit name check merge emptyValue getSubOptions getSubModules substSubModules typeMerge functor deprecationMessage nestedTypes;
+      inherit name check merge emptyValue getSubOptions getSubModules substSubModules typeMerge functor deprecationMessage nestedTypes conditional;
       description = if description == null then name else description;
     };
 
@@ -162,6 +165,10 @@ rec {
   # nixos/doc/manual/development/option-types.xml!
   types = rec {
 
+    unconditional = elemType: elemType // {
+      conditional = false;
+    };
+
     anything = mkOptionType {
       name = "anything";
       description = "anything";
@@ -423,30 +430,7 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
-    # A version of attrsOf that's lazy in its values at the expense of
-    # conditional definitions not working properly. E.g. defining a value with
-    # `foo.attr = mkIf false 10`, then `foo ? attr == true`, whereas with
-    # attrsOf it would correctly be `false`. Accessing `foo.attr` would throw an
-    # error that it's not defined. Use only if conditional definitions don't make sense.
-    lazyAttrsOf = elemType: mkOptionType rec {
-      name = "lazyAttrsOf";
-      description = "lazy attribute set of ${elemType.description}s";
-      check = isAttrs;
-      merge = loc: defs:
-        zipAttrsWith (name: defs:
-          let merged = mergeDefinitions (loc ++ [name]) elemType defs;
-          # mergedValue will trigger an appropriate error when accessed
-          in merged.optionalValue.value or elemType.emptyValue.value or merged.mergedValue
-        )
-        # Push down position info.
-        (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
-      emptyValue = { value = {}; };
-      getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name>"]);
-      getSubModules = elemType.getSubModules;
-      substSubModules = m: lazyAttrsOf (elemType.substSubModules m);
-      functor = (defaultFunctor name) // { wrapped = elemType; };
-      nestedTypes.elemType = elemType;
-    };
+    lazyAttrsOf = elemType: attrsOf (unconditional elemType);
 
     # TODO: drop this in the future:
     loaOf = elemType: types.attrsOf elemType // {
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 56ffa8e9d79c..c20e3ea6cbe5 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -201,6 +201,19 @@ Value types are types that take a value parameter.
         requires using a function:
         `the-submodule = { ... }: { options = { ... }; }`.
 
+`types.unconditional` *`t`*
+
+:   The same as *`t`*, but without full support for conditional definitions
+    using `lib.mkIf <cond>`. This has the advantage that when used as the
+    element type in `types.attrsOf` and `types.listOf`, the attribute keys and
+    the list length respectively can be known without evaluating each
+    individual attribute/list value, keeping these structures lazy.
+    For instance, this prevents a case of infinite recursion by allowing elements
+    in an attribute set to reference other elements of the same attribute set
+    via the `config` module argument.
+    If `lib.mkIf <cond>` is used on such a type, the value is assumed to exist,
+    but an error is thrown when evaluated and the condition is false.
+
 ## Composed Types {#sec-option-types-composed}
 
 Composed types are types that take a type as parameter. `listOf
diff --git a/nixos/doc/manual/from_md/development/option-types.section.xml b/nixos/doc/manual/from_md/development/option-types.section.xml
index 76ffb6f837c3..62f2b8d571e4 100644
--- a/nixos/doc/manual/from_md/development/option-types.section.xml
+++ b/nixos/doc/manual/from_md/development/option-types.section.xml
@@ -392,6 +392,31 @@
           </itemizedlist>
         </listitem>
       </varlistentry>
+      <varlistentry>
+        <term>
+          <literal>types.unconditional</literal>
+          <emphasis><literal>t</literal></emphasis>
+        </term>
+        <listitem>
+          <para>
+            The same as <emphasis><literal>t</literal></emphasis>, but
+            without full support for conditional definitions using
+            <literal>lib.mkIf &lt;cond&gt;</literal>. This has the
+            advantage that when used as the element type in
+            <literal>types.attrsOf</literal> and
+            <literal>types.listOf</literal>, the attribute keys and the
+            list length respectively can be known without evaluating
+            each individual attribute/list value, keeping these
+            structures lazy. For instance, this prevents a case of
+            infinite recursion by allowing elements in an attribute set
+            to reference other elements of the same attribute set via
+            the <literal>config</literal> module argument. If
+            <literal>lib.mkIf &lt;cond&gt;</literal> is used on such a
+            type, the value is assumed to exist, but an error is thrown
+            when evaluated and the condition is false.
+          </para>
+        </listitem>
+      </varlistentry>
     </variablelist>
   </section>
   <section xml:id="sec-option-types-composed">
