From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.modules.importApply: init
Date: Sun, 07 May 2023 22:41:24 +0000
Message-ID: <230588.patch.91cd35171b9f@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588/commits/91cd35171b9ff74ae24a3787bebb6f641401d069
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brings variables from rich scopes to modules defined in separate files.

A helper for functions in files that return a module.
---
 lib/modules.nix                             | 43 +++++++++++++++++++++
 lib/tests/modules.sh                        |  8 ++++
 lib/tests/modules/importApply-disabling.nix |  4 ++
 lib/tests/modules/importApply-function.nix  |  5 +++
 lib/tests/modules/importApply.nix           |  8 ++++
 5 files changed, 68 insertions(+)
 create mode 100644 lib/tests/modules/importApply-disabling.nix
 create mode 100644 lib/tests/modules/importApply-function.nix
 create mode 100644 lib/tests/modules/importApply.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index b9e9ca1e5d78..064312a07f5d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1366,6 +1366,48 @@ let
       ]);
     };
 
+  /*
+    Imports a nix file much like the module system would, but also pass extra
+    arguments.
+
+    This solves the problem of being unable to pass a value from the lexical
+    scope to a single module. This occurs when you return a module from a rich
+    scope, such as that of a flake.
+
+    While you could do `import <file> { ... }` yourself, the result
+    is not as good, because `import` is unaware and does not return the location.
+    `importApply` does keep this location, so that it can be used in error
+    messages.
+
+    The nix file must contain a function that returns a module. A module may
+    itself be a function. See the example below.
+
+    This function does not add support for deduplication and `disabledModules`,
+    although that could be achieved by wrapping the returned module. The reason
+    for this is that second argument of `importApply` may not be the same for
+    different invocations of `importApply`. Hence, the file name may not be a
+    key.
+
+    Example
+
+        # lib.nix
+        imports = [
+          (lib.modules.importApply ./module.nix { bar = bar; })
+        ];
+
+        # module.nix
+        { bar }:
+        { lib, config, ... }:
+        {
+          options = ...;
+          config = ... bar ...;
+        }
+
+  */
+  importApply =
+    modulePath: staticArgs:
+      lib.setDefaultModuleLocation modulePath (import modulePath staticArgs);
+
   /* Use this function to import a JSON file as NixOS configuration.
 
      modules.importJSON :: path -> attrs
@@ -1415,6 +1457,7 @@ private //
     filterOverrides'
     fixMergeModules
     fixupOptionType  # should be private?
+    importApply
     importJSON
     importTOML
     mergeDefinitions
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 3a23766a17f5..c42469af19c9 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -247,6 +247,14 @@ checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-if-foo-e
 checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-foo-if-enable.nix
 checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-foo-enable-if.nix
 
+# Check importApply
+checkConfigOutput '"abc"' config.value ./importApply.nix
+# importApply does not set a key.
+# Disabling the function file is not sufficient, because importApply can't reasonably assume that the key is unique.
+# e.g. user may call it multiple times with different arguments and expect each of the module to apply.
+# While this is excusable for the disabledModules aspect, it is not for the deduplication of modules.
+checkConfigOutput '"abc"' config.value ./importApply-disabling.nix
+
 # Check disabledModules with config definitions and option declarations.
 set -- config.enable ./define-enable.nix ./declare-enable.nix
 checkConfigOutput '^true$' "$@"
diff --git a/lib/tests/modules/importApply-disabling.nix b/lib/tests/modules/importApply-disabling.nix
new file mode 100644
index 000000000000..016036dd8af5
--- /dev/null
+++ b/lib/tests/modules/importApply-disabling.nix
@@ -0,0 +1,4 @@
+{
+  imports = [ ./importApply.nix ];
+  disabledModules = [ ./importApply-function.nix ];
+}
diff --git a/lib/tests/modules/importApply-function.nix b/lib/tests/modules/importApply-function.nix
new file mode 100644
index 000000000000..7c193a912d49
--- /dev/null
+++ b/lib/tests/modules/importApply-function.nix
@@ -0,0 +1,5 @@
+{ foo }:
+{ lib, config, ... }:
+{
+  value = foo;
+}
diff --git a/lib/tests/modules/importApply.nix b/lib/tests/modules/importApply.nix
new file mode 100644
index 000000000000..077227745a74
--- /dev/null
+++ b/lib/tests/modules/importApply.nix
@@ -0,0 +1,8 @@
+{ lib, ... }: {
+  options.value = lib.mkOption {
+    default = 1;
+  };
+  imports = [
+    (lib.modules.importApply ./importApply-function.nix { foo = "abc"; })
+  ];
+}
