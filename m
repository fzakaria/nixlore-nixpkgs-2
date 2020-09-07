From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/tests: Add tests for types.orderOf
Date: Mon, 07 Sep 2020 19:45:15 +0000
Message-ID: <97392.patch.8e6a1337c884@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392/commits/8e6a1337c884368c944b0a4376b1ab500760097c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                         | 16 ++++++++
 lib/tests/modules/order/cycle.nix            |  5 +++
 lib/tests/modules/order/multiple-options.nix | 42 ++++++++++++++++++++
 lib/tests/modules/order/orderable.nix        | 23 +++++++++++
 lib/tests/modules/order/single-option.nix    | 22 ++++++++++
 5 files changed, 108 insertions(+)
 create mode 100644 lib/tests/modules/order/cycle.nix
 create mode 100644 lib/tests/modules/order/multiple-options.nix
 create mode 100644 lib/tests/modules/order/orderable.nix
 create mode 100644 lib/tests/modules/order/single-option.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 943deebe3c09..05028bc42a90 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -233,6 +233,22 @@ checkConfigError 'infinite recursion encountered' config.foo ./freeform-attrsOf.
 checkConfigError 'The option .* is used but not defined' config.foo ./freeform-lazyAttrsOf.nix ./freeform-unstr-dep-str.nix
 checkConfigOutput 24 config.foo ./freeform-lazyAttrsOf.nix ./freeform-unstr-dep-str.nix ./define-value-string.nix
 
+## orderOf
+# Check whether two elements with after/before are ordered correctly
+checkConfigOutput e config.value.0.data ./order/single-option.nix ./order/orderable.nix
+checkConfigOutput d config.value.1.data ./order/single-option.nix ./order/orderable.nix
+checkConfigOutput c config.value.2.data ./order/single-option.nix ./order/orderable.nix
+checkConfigOutput b config.value.3.data ./order/single-option.nix ./order/orderable.nix
+checkConfigOutput a config.value.4.data ./order/single-option.nix ./order/orderable.nix
+# Check that a cycle throws an error
+checkConfigError 'Cycle detected when trying to order option .*: a -> e -> d -> b -> a' config.value ./order/single-option.nix ./order/cycle.nix
+# Check that multiple orderOf declarations can be merged
+checkConfigOutput e config.value.0.data ./order/multiple-options.nix ./order/orderable.nix
+checkConfigOutput d config.value.1.data ./order/multiple-options.nix ./order/orderable.nix
+checkConfigOutput c config.value.2.data ./order/multiple-options.nix ./order/orderable.nix
+checkConfigOutput b config.value.3.data ./order/multiple-options.nix ./order/orderable.nix
+checkConfigOutput a config.value.4.data ./order/multiple-options.nix ./order/orderable.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/order/cycle.nix b/lib/tests/modules/order/cycle.nix
new file mode 100644
index 000000000000..66f1b52bf5d8
--- /dev/null
+++ b/lib/tests/modules/order/cycle.nix
@@ -0,0 +1,5 @@
+{
+  imports = [ ./orderable.nix ];
+
+  value.a.before.e = true;
+}
diff --git a/lib/tests/modules/order/multiple-options.nix b/lib/tests/modules/order/multiple-options.nix
new file mode 100644
index 000000000000..d9a72cefeea2
--- /dev/null
+++ b/lib/tests/modules/order/multiple-options.nix
@@ -0,0 +1,42 @@
+{ lib, ... }: {
+  imports = [
+    {
+      options.value = lib.mkOption {
+        type = lib.types.orderOf {
+          elemType = lib.types.submodule ({ name, ... }: {
+            options.data = lib.mkOption {
+              type = lib.types.str;
+              default = name;
+            };
+          });
+        };
+      };
+    }
+    {
+      options.value = lib.mkOption {
+        type = lib.types.orderOf {
+          before = a: b: a.value.before.${b.name} or false;
+          elemType = lib.types.submodule {
+            options.before = lib.mkOption {
+              type = lib.types.attrsOf lib.types.bool;
+              default = {};
+            };
+          };
+        };
+      };
+    }
+    {
+      options.value = lib.mkOption {
+        type = lib.types.orderOf {
+          before = a: b: b.value.after.${a.name} or false;
+          elemType = lib.types.submodule {
+            options.after = lib.mkOption {
+              type = lib.types.attrsOf lib.types.bool;
+              default = {};
+            };
+          };
+        };
+      };
+    }
+  ];
+}
diff --git a/lib/tests/modules/order/orderable.nix b/lib/tests/modules/order/orderable.nix
new file mode 100644
index 000000000000..bb5f04e2ecd9
--- /dev/null
+++ b/lib/tests/modules/order/orderable.nix
@@ -0,0 +1,23 @@
+{
+
+  config.value = {
+    e = {
+      before.c = true;
+      before.a = true;
+    };
+    d = {
+      after.e = true;
+    };
+    c = {
+      after.e = true;
+      before.b = true;
+    };
+    b = {
+      after.d = true;
+      before.a = true;
+    };
+    a = {
+      after.d = true;
+    };
+  };
+}
diff --git a/lib/tests/modules/order/single-option.nix b/lib/tests/modules/order/single-option.nix
new file mode 100644
index 000000000000..7ea4f6ce001e
--- /dev/null
+++ b/lib/tests/modules/order/single-option.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+{
+  options.value = lib.mkOption {
+    type = lib.types.orderOf {
+      before = a: b: a.value.before.${b.name} or false || b.value.after.${a.name} or false;
+      elemType = lib.types.submodule ({ name, ... }: {
+        options.data = lib.mkOption {
+          type = lib.types.str;
+          default = name;
+        };
+        options.after = lib.mkOption {
+          type = lib.types.attrsOf lib.types.bool;
+          default = {};
+        };
+        options.before = lib.mkOption {
+          type = lib.types.attrsOf lib.types.bool;
+          default = {};
+        };
+      });
+    };
+  };
+}
