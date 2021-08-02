From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib/types: Introduce types.unconditional
Date: Mon, 02 Aug 2021 20:15:15 +0000
Message-ID: <132448.patch.070b8d9c0354@nixpkgs.nixlore.dev>
In-Reply-To: <132448@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448/commits/070b8d9c03546c87430b8fefe91d00ca736e8d39
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows replacing `types.lazyAttrsOf elemType` with `types.attrsOf
(types.unconditional elemType)`. Also works with lists: `types.listOf
(types.unconditional elemType)`.
---
 lib/modules.nix                               |  6 ++-
 lib/tests/modules.sh                          | 10 +++++
 lib/tests/modules/unconditional.nix           | 40 +++++++++++++++++++
 lib/types.nix                                 | 34 +++++-----------
 .../development/option-types.section.md       | 13 ++++++
 .../development/option-types.section.xml      | 25 ++++++++++++
 6 files changed, 101 insertions(+), 27 deletions(-)
 create mode 100644 lib/tests/modules/unconditional.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 1bc35df91df8..fd507c58f4bc 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -642,7 +642,7 @@ rec {
 
     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
     mergedValue =
-      if isDefined then
+      if defsFinal != [] then
         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
         else let allInvalid = filter (def: ! type.check def.value) defsFinal;
         in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
@@ -653,7 +653,9 @@ rec {
         # handling.  If changed here, please change it there too.)
         throw "The option `${showOption loc}' is used but not defined.";
 
-    isDefined = defsFinal != [];
+    # Note: We use `or true` in case `lib.types` from an older nixpkgs version
+    # that doesn't set `conditional` is used. Avoids some trouble down the road
+    isDefined = type.conditional or true -> defsFinal != [];
 
     optionalValue =
       if isDefined then { value = mergedValue; }
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 3e6ba42d843d..e40af61f7e03 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -299,6 +299,16 @@ checkConfigOutput "10" config.processedToplevel ./raw.nix
 checkConfigError "The unique option .multiple. is defined multiple times" config.multiple ./raw.nix
 checkConfigOutput "bar" config.priorities ./raw.nix
 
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
index 000000000000..74695a545224
--- /dev/null
+++ b/lib/tests/modules/unconditional.nix
@@ -0,0 +1,40 @@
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
+
+}
diff --git a/lib/types.nix b/lib/types.nix
index 1b5a2ac17ca0..b54cc3ec323f 100644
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
 
@@ -169,6 +172,10 @@ rec {
       merge = mergeOneOption;
     };
 
+    unconditional = elemType: elemType // {
+      conditional = false;
+    };
+
     anything = mkOptionType {
       name = "anything";
       description = "anything";
@@ -417,30 +424,7 @@ rec {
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
index 042bf67068d6..af05fafd2629 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -210,6 +210,19 @@ Value types are types that take a value parameter.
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
index adffdb69987e..a6fbe9a7f47c 100644
--- a/nixos/doc/manual/from_md/development/option-types.section.xml
+++ b/nixos/doc/manual/from_md/development/option-types.section.xml
@@ -408,6 +408,31 @@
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
