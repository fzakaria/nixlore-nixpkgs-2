From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib/types: Add `enumMap`
Date: Thu, 03 Aug 2023 09:41:50 +0000
Message-ID: <246939.patch.4172d922e8d2@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939/commits/4172d922e8d2925e7985de45be0cb71b54cc3171
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  6 ++++
 lib/tests/modules/enumMap.nix                 | 35 +++++++++++++++++++
 lib/types.nix                                 |  8 +++++
 .../development/option-types.section.md       |  6 ++++
 4 files changed, 55 insertions(+)
 create mode 100644 lib/tests/modules/enumMap.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index b933a24a57a1..8fa907cb438c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -439,6 +439,12 @@ checkConfigOutput '^"The option `a\.b. defined in `.*/doRename-warnings\.nix. ha
 checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
 checkConfigOutput '^"pear\\npear"$' config.twice.raw ./merge-module-with-key.nix
 
+# types.enumMap
+checkConfigOutput "bar" config.map ./enumMap.nix
+checkConfigError "The option \`multiple\' has conflicting definition values" config.multiple ./enumMap.nix
+checkConfigOutput "foo" config.merge ./enumMap.nix
+checkConfigOutput "foo" config.priorities ./enumMap.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/enumMap.nix b/lib/tests/modules/enumMap.nix
new file mode 100644
index 000000000000..5e3e1a8b1a35
--- /dev/null
+++ b/lib/tests/modules/enumMap.nix
@@ -0,0 +1,35 @@
+{ lib, ... }:
+let
+  foo_bar = lib.types.enumMap { "foo" = "bar"; };
+  bar_foo = lib.types.enumMap { "bar" = "foo"; };
+  merged = lib.defaultTypeMerge foo_bar.functor bar_foo.functor;
+in
+{
+  options = {
+    map = lib.mkOption {
+      type = foo_bar;
+    };
+    multiple = lib.mkOption {
+      type = merged;
+    };
+    merge = lib.mkOption {
+      type = merged;
+    };
+    priorities = lib.mkOption {
+      type = merged;
+    };
+  };
+
+  config = {
+    map = "foo";
+    multiple = lib.mkMerge [
+      "foo"
+      "bar"
+    ];
+    merge = "bar";
+    priorities = lib.mkMerge [
+      "foo"
+      (lib.mkForce "bar")
+    ];
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index ddd37f260c9a..70222c79f77f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -848,6 +848,14 @@ rec {
         functor = (defaultFunctor name) // { payload = values; binOp = a: b: unique (a ++ b); };
       };
 
+    # Similar to `enum (attrNames mapping)` but merges to `mapping.${name}`
+    enumMap = mapping:
+      enum (attrNames mapping) // rec {
+        name = "enumMap";
+        merge = loc: defs: mapping.${mergeEqualOption loc defs};
+        functor = (defaultFunctor name) // { type = enumMap; payload = mapping; binOp = a: b: a // b; };
+      };
+
     # Either value of type `t1` or `t2`.
     either = t1: t2: mkOptionType rec {
       name = "either";
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 44bb3b4782e1..c1d6490e64cd 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -35,6 +35,12 @@ merging is handled.
 :   One element of the list *`l`*, e.g. `types.enum [ "left" "right" ]`.
     Multiple definitions cannot be merged.
 
+`types.enumMap` *`a`*
+
+:   A type that takes one attribute name of the set *`a`* and maps it
+    to it's value, e.g. `types.enumMap { "name" = "value"; ... }`.
+    Multiple definitions cannot be merged.
+
 `types.anything`
 
 :   A type that accepts any value and recursively merges attribute sets
