From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: Add configuration type
Date: Sat, 06 May 2023 18:49:05 +0000
Message-ID: <230377.patch.de884c5923a2@nixpkgs.nixlore.dev>
In-Reply-To: <230377@nixpkgs.nixlore.dev>
References: <230377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230377/commits/de884c5923a2e657f17c16ae3e535e15a614046e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          | 37 +++++++++++++++
 .../gradual-type-arbitrary-class.nix          | 30 ++++++++++++
 .../types-configuration/gradual-type.nix      | 29 ++++++++++++
 .../types-configuration/gradual-value.nix     | 29 ++++++++++++
 .../modules/types-configuration/mismatch.nix  | 30 ++++++++++++
 .../types-configuration/non-gradual-value.nix | 29 ++++++++++++
 .../types-configuration/type-merge-fail.nix   | 30 ++++++++++++
 .../types-configuration/type-merge-ok.nix     | 27 +++++++++++
 lib/types.nix                                 | 40 ++++++++++++++++
 .../development/option-types.section.md       | 47 +++++++++++++++++++
 10 files changed, 328 insertions(+)
 create mode 100644 lib/tests/modules/types-configuration/gradual-type-arbitrary-class.nix
 create mode 100644 lib/tests/modules/types-configuration/gradual-type.nix
 create mode 100644 lib/tests/modules/types-configuration/gradual-value.nix
 create mode 100644 lib/tests/modules/types-configuration/mismatch.nix
 create mode 100644 lib/tests/modules/types-configuration/non-gradual-value.nix
 create mode 100644 lib/tests/modules/types-configuration/type-merge-fail.nix
 create mode 100644 lib/tests/modules/types-configuration/type-merge-ok.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 45c247cbbea6..59a305f14c0e 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -380,6 +380,43 @@ checkConfigError 'Could not load a value as a module, because it is of type "fla
 checkConfigOutput '^true$' "$@" config.enable ./declare-enable.nix ./define-enable-with-top-level-mkIf.nix
 checkConfigError 'Could not load a value as a module, because it is of type "configuration", in file .*/import-configuration.nix.*please only import the modules that make up the configuration.*' config ./import-configuration.nix
 
+# types.configuration
+test_types_configuration() {
+    # It detects cases where a configuration of the wrong class is assigned.
+    checkConfigError 'error: A definition for option .example1. is not of type .configuration of class exampleFooClass..' \
+    config.result.example1.config ./types-configuration/mismatch.nix
+
+    # types.configuration can only be merged when both declarations expect the same class.
+    # We might want to relax this in the future, if a pattern of making an option
+    # heterogeneous proves useful, but for now it's a good sanity check.
+    checkConfigError 'error: A configuration option is declared multiple times with conflicting classes class...Example and class...Example' \
+    config.result.example1 ./types-configuration/type-merge-fail.nix
+
+    # By default, it rejects unclassed configurations. This is a good default for when
+    # the configurations can be expect to all have been created by a recent version
+    # that sets the class.
+    checkConfigError 'error: A definition for option .example1. is not of type .configuration of class exampleFooClass..' \
+    config.result.example1.config ./types-configuration/non-gradual-value.nix
+
+    # All good.
+    checkConfigOutput '"bar"' \
+    config.result.example1.config.foo ./types-configuration/type-merge-ok.nix
+
+    # We can permit unclassed configurations by setting the permitUnknowClass option.
+    # This makes the typing "gradual".
+    checkConfigOutput '"bar"' \
+    config.result.example1.config.foo ./types-configuration/gradual-value.nix
+
+    # If the type doesn't specify a class, no class is required of the configuration.
+    checkConfigOutput '"bar"' \
+    config.result.example1.config.foo ./types-configuration/gradual-type.nix
+
+    # Not only that; any class will do.
+    checkConfigOutput '"bar"' \
+    config.result.example1.config.foo ./types-configuration/gradual-type-arbitrary-class.nix
+}
+test_types_configuration
+
 # doRename works when `warnings` does not exist.
 checkConfigOutput '^1234$' config.c.d.e ./doRename-basic.nix
 # doRename adds a warning.
diff --git a/lib/tests/modules/types-configuration/gradual-type-arbitrary-class.nix b/lib/tests/modules/types-configuration/gradual-type-arbitrary-class.nix
new file mode 100644
index 000000000000..341115fc5f17
--- /dev/null
+++ b/lib/tests/modules/types-configuration/gradual-type-arbitrary-class.nix
@@ -0,0 +1,30 @@
+{ config, lib, ... }: {
+  imports = [
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { };
+      };
+    }
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { };
+      };
+    }
+  ];
+  options.result = lib.mkOption { type = lib.types.attrsOf lib.types.raw; };
+
+  config = {
+    result.example1 = config.example1;
+    example1 = lib.evalModules {
+      class = "exampleBarClass";
+      modules = [ {
+        options = {
+          foo = lib.mkOption { type = lib.types.str; };
+        };
+        config = {
+          foo = "bar";
+        };
+      } ];
+    };
+  };
+}
diff --git a/lib/tests/modules/types-configuration/gradual-type.nix b/lib/tests/modules/types-configuration/gradual-type.nix
new file mode 100644
index 000000000000..ddd2d5ad86b7
--- /dev/null
+++ b/lib/tests/modules/types-configuration/gradual-type.nix
@@ -0,0 +1,29 @@
+{ config, lib, ... }: {
+  imports = [
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { };
+      };
+    }
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { };
+      };
+    }
+  ];
+  options.result = lib.mkOption { type = lib.types.attrsOf lib.types.raw; };
+
+  config = {
+    result.example1 = config.example1;
+    example1 = lib.evalModules {
+      modules = [ {
+        options = {
+          foo = lib.mkOption { type = lib.types.str; };
+        };
+        config = {
+          foo = "bar";
+        };
+      } ];
+    };
+  };
+}
diff --git a/lib/tests/modules/types-configuration/gradual-value.nix b/lib/tests/modules/types-configuration/gradual-value.nix
new file mode 100644
index 000000000000..1dfaa4de0cd0
--- /dev/null
+++ b/lib/tests/modules/types-configuration/gradual-value.nix
@@ -0,0 +1,29 @@
+{ config, lib, ... }: {
+  imports = [
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { class = "exampleFooClass"; allowUnknownClass = true; };
+      };
+    }
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { };
+      };
+    }
+  ];
+  options.result = lib.mkOption { type = lib.types.attrsOf lib.types.raw; };
+
+  config = {
+    result.example1 = config.example1;
+    example1 = lib.evalModules {
+      modules = [ {
+        options = {
+          foo = lib.mkOption { type = lib.types.str; };
+        };
+        config = {
+          foo = "bar";
+        };
+      } ];
+    };
+  };
+}
diff --git a/lib/tests/modules/types-configuration/mismatch.nix b/lib/tests/modules/types-configuration/mismatch.nix
new file mode 100644
index 000000000000..91eff4bb634b
--- /dev/null
+++ b/lib/tests/modules/types-configuration/mismatch.nix
@@ -0,0 +1,30 @@
+{ config, lib, ... }: {
+  imports = [
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { class = "exampleFooClass"; };
+      };
+    }
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { };
+      };
+    }
+  ];
+  options.result = lib.mkOption { type = lib.types.attrsOf lib.types.raw; };
+
+  config = {
+    result.example1 = config.example1;
+    example1 = lib.evalModules {
+      class = "exampleBarClass";
+      modules = [ {
+        options = {
+          foo = lib.mkOption { type = lib.types.str; };
+        };
+        config = {
+          foo = "bar";
+        };
+      } ];
+    };
+  };
+}
diff --git a/lib/tests/modules/types-configuration/non-gradual-value.nix b/lib/tests/modules/types-configuration/non-gradual-value.nix
new file mode 100644
index 000000000000..893338569bc3
--- /dev/null
+++ b/lib/tests/modules/types-configuration/non-gradual-value.nix
@@ -0,0 +1,29 @@
+{ config, lib, ... }: {
+  imports = [
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { class = "exampleFooClass"; };
+      };
+    }
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { };
+      };
+    }
+  ];
+  options.result = lib.mkOption { type = lib.types.attrsOf lib.types.raw; };
+
+  config = {
+    result.example1 = config.example1;
+    example1 = lib.evalModules {
+      modules = [ {
+        options = {
+          foo = lib.mkOption { type = lib.types.str; };
+        };
+        config = {
+          foo = "bar";
+        };
+      } ];
+    };
+  };
+}
diff --git a/lib/tests/modules/types-configuration/type-merge-fail.nix b/lib/tests/modules/types-configuration/type-merge-fail.nix
new file mode 100644
index 000000000000..ee975cf6a6f6
--- /dev/null
+++ b/lib/tests/modules/types-configuration/type-merge-fail.nix
@@ -0,0 +1,30 @@
+{ config, lib, ... }: {
+  imports = [
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { class = "classFooExample"; };
+      };
+    }
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { class = "classBarExample"; };
+      };
+    }
+
+    {
+      options.example2 = lib.mkOption {
+        type = lib.types.configuration { class = "classFooExample"; };
+      };
+    }
+
+  ];
+  options.result = lib.mkOption { type = lib.types.attrsOf lib.types.raw; };
+
+  config = {
+    result.example1 = config.example1;
+    example1 = lib.evalModules { modules = [ ]; };
+
+    result.example2 = config.example2;
+    example2 = lib.evalModules { modules = [ ]; class = "classBarExample"; };
+  };
+}
diff --git a/lib/tests/modules/types-configuration/type-merge-ok.nix b/lib/tests/modules/types-configuration/type-merge-ok.nix
new file mode 100644
index 000000000000..7c1cd23d6a96
--- /dev/null
+++ b/lib/tests/modules/types-configuration/type-merge-ok.nix
@@ -0,0 +1,27 @@
+{ config, lib, ... }: {
+  imports = [
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { class = "classFooExample"; allowUnknownClass = true; };
+      };
+    }
+    {
+      options.example1 = lib.mkOption {
+        type = lib.types.configuration { };
+      };
+    }
+  ];
+  options.result = lib.mkOption { type = lib.types.attrsOf lib.types.raw; };
+
+  config = {
+    result.example1 = config.example1;
+    example1 = lib.evalModules { modules = [ {
+      options = {
+        foo = lib.mkOption { type = lib.types.str; };
+      };
+      config = {
+        foo = "bar";
+      };
+    } ]; };
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index e0da18a2febb..fdb5df0a5baf 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -797,6 +797,46 @@ rec {
         };
       };
 
+    configuration = { class ? null, allowUnknownClass ? false, allowLegacyType ? false }:
+      let
+        checkType =
+          if allowLegacyType then
+            x: x._type or null == "configuration" || (x?config && x?options)
+          else
+            x: x._type or null == "configuration";
+      in
+      mkOptionType rec {
+        name = "configuration";
+        description = if class == null then "configuration" else "configuration of class ${class}";
+        descriptionClass = "noun";
+        check =
+          if class == null then checkType
+          else
+            x: checkType x && (
+              (x._module.class or null) == class
+              || (allowUnknownClass && (x._module.class or null) == null)
+            );
+        merge = mergeUniqueOption { message = "Merging is not supported for `configuration` values. Extend the modules that constructed this configuration instead."; };
+        functor = defaultFunctor name // {
+          payload = { inherit class allowUnknownClass allowLegacyType; };
+          binOp = lhs: rhs: {
+            class =
+              if lhs.class == null
+              then rhs.class
+              else if rhs.class == null
+              then lhs.class
+              else if lhs.class == rhs.class
+              then lhs.class
+              else throw "A configuration option is declared multiple times with conflicting classes ${lhs.class} and ${rhs.class}";
+            # Permissive merging, so that if either declaration wants to allow
+            # unknown classes, the result will allow unknown classes. This leads
+            # to fewer false class errors.
+            allowUnknownClass = lhs.allowUnknownClass || rhs.allowUnknownClass;
+            allowLegacyType = lhs.allowLegacyType || rhs.allowLegacyType;
+          };
+        };
+      };
+
     # A value from a set of allowed ones.
     enum = values:
       let
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 9e2ecb8e3562..b69c5b2091e1 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -196,6 +196,22 @@ merging is handled.
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
 
+Usually you want submodules, but this section describes all types that allow modules to be used.
+
+<!-- TODO: support markdown tables in NixOS docs, or move this to Nixpkgs. Unprettified it works in Nixpkgs docs! -->
+
+```
+   Type            | Type declaration       | Definition values          | Merged option value
+ .-----------------|------------------------|----------------------------|----------------------------.
+ | deferredModule  | some options, perhaps  | unevaluated modules        | unevaluated modules        |
+ |                 |                        |                            |                            |
+ | submodule       | all options, usually   | unevaluated modules        | evaluated config           |
+ |                 |                        |                            |                            |
+ | configuration   | nothing except class   | evaluated { config, ... }  | evaluated { config, ... }  |
+ |                 |                        | (only one)                 | (not merged)               |
+ '-----------------|------------------------|----------------------------|----------------------------'
+```
+
 `types.submodule` *`o`*
 
 :   A set of sub options *`o`*. *`o`* can be an attribute set, a function
@@ -263,6 +279,37 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
     more convenient and discoverable than expecting the module user to
     type-merge with the `attrsOf submodule` option.
 
+`types.configuration {` *`class`*, *`allowUnknownClass`* `? false,` *`allowLegacyType`* ` ? false }`
+
+:   The result of a `lib.evalModules` invocation. While it is generally
+    preferable to use a `submodule` to represent configurations, it is possible
+    to accept the result of another, otherwise stand-alone module system
+    invocation.
+
+    This module system invocation may come from a different module system
+    application. NixOS and home-manager are examples of module system applications.
+
+    The type check of this module system result is influenced by the following
+    parameters.
+
+    -   *`class`*, an optional string. When set to non-null, it requires that
+        the configuration was created with the same `class`. Any module system
+        application should set the `class` argument in its main `evalModules`
+        invocation.
+
+        This **must not** be used before the `class` string is set in stone,
+        even if `allowUnknownClass == true`.
+
+    -   *`allowUnknownClass`*, an optional boolean that defaults to `false`.
+        When `true`, configurations without a `class` will be accepted. This is
+        allows for a migration period during which configurations of older
+        versions of the module system application.
+
+    -   *`allowLegacyType`*, an optional boolean that defaults to `false`.
+        When `true`, configurations without a `_type` attribute, are permitted.
+        These are returned by Nixpkgs `lib` versions before 23.05.
+
+
 ## Composed types {#sec-option-types-composed}
 
 Composed types are types that take a type as parameter. `listOf
