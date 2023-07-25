From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests: move dummy warnings implementation into common module
Date: Tue, 25 Jul 2023 00:03:16 +0000
Message-ID: <245274.patch.3ff6e726ff2a@nixpkgs.nixlore.dev>
In-Reply-To: <245274@nixpkgs.nixlore.dev>
References: <245274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245274/commits/3ff6e726ff2abca3cb8aff41981ba47042c02d2b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few tests use lib.mk*OptionModule which sometimes set config.warnings,
so the corresponding option needs to be defined. This commit moves this
into dummy-warnings-module.nix which can be reused in many tests.
---
 .../modules/alias-with-priority-can-override.nix  | 15 +++------------
 lib/tests/modules/alias-with-priority.nix         | 15 +++------------
 lib/tests/modules/doRename-warnings.nix           |  3 ++-
 lib/tests/modules/dummy-warnings-module.nix       | 14 ++++++++++++++
 4 files changed, 22 insertions(+), 25 deletions(-)
 create mode 100644 lib/tests/modules/dummy-warnings-module.nix

diff --git a/lib/tests/modules/alias-with-priority-can-override.nix b/lib/tests/modules/alias-with-priority-can-override.nix
index 9a18c9d9f613..b0766d8d5445 100644
--- a/lib/tests/modules/alias-with-priority-can-override.nix
+++ b/lib/tests/modules/alias-with-priority-can-override.nix
@@ -19,21 +19,12 @@ with lib;
         Some descriptive text
       '';
     };
-
-    # mkAliasOptionModule sets warnings, so this has to be defined.
-    warnings = mkOption {
-      internal = true;
-      default = [];
-      type = types.listOf types.str;
-      example = [ "The `foo' service is deprecated and will go away soon!" ];
-      description = ''
-        This option allows modules to show warnings to users during
-        the evaluation of the system configuration.
-      '';
-    };
   };
 
   imports = [
+    # mkAliasOptionModule sets warnings, so this has to be imported.
+    ./dummy-warnings-module.nix
+
     # Create an alias for the "enable" option.
     (mkAliasOptionModule [ "enableAlias" ] [ "enable" ])
 
diff --git a/lib/tests/modules/alias-with-priority.nix b/lib/tests/modules/alias-with-priority.nix
index a35a06fc6974..ccb6c20a71f8 100644
--- a/lib/tests/modules/alias-with-priority.nix
+++ b/lib/tests/modules/alias-with-priority.nix
@@ -19,21 +19,12 @@ with lib;
         Some descriptive text
       '';
     };
-
-    # mkAliasOptionModule sets warnings, so this has to be defined.
-    warnings = mkOption {
-      internal = true;
-      default = [];
-      type = types.listOf types.str;
-      example = [ "The `foo' service is deprecated and will go away soon!" ];
-      description = ''
-        This option allows modules to show warnings to users during
-        the evaluation of the system configuration.
-      '';
-    };
   };
 
   imports = [
+    # mkAliasOptionModule sets warnings, so this has to be imported.
+    ./dummy-warnings-module.nix
+
     # Create an alias for the "enable" option.
     (mkAliasOptionModule [ "enableAlias" ] [ "enable" ])
 
diff --git a/lib/tests/modules/doRename-warnings.nix b/lib/tests/modules/doRename-warnings.nix
index 6f0f1e87e3aa..3361e151d92b 100644
--- a/lib/tests/modules/doRename-warnings.nix
+++ b/lib/tests/modules/doRename-warnings.nix
@@ -1,9 +1,10 @@
 { lib, config, ... }: {
   imports = [
+    # doRename sets warnings, so this has to be imported.
+    ./dummy-warnings-module.nix
     (lib.doRename { from = ["a" "b"]; to = ["c" "d" "e"]; warn = true; use = x: x; visible = true; })
   ];
   options = {
-    warnings = lib.mkOption { type = lib.types.listOf lib.types.str; };
     c.d.e = lib.mkOption {};
     result = lib.mkOption {};
   };
diff --git a/lib/tests/modules/dummy-warnings-module.nix b/lib/tests/modules/dummy-warnings-module.nix
new file mode 100644
index 000000000000..68591e4832e9
--- /dev/null
+++ b/lib/tests/modules/dummy-warnings-module.nix
@@ -0,0 +1,14 @@
+{ lib, ... }:
+
+{
+  options.warnings = lib.mkOption {
+    internal = true;
+    default = [];
+    type = lib.types.listOf lib.types.str;
+    example = [ "The `foo' service is deprecated and will go away soon!" ];
+    description = ''
+      This option allows modules to show warnings to users during
+      the evaluation of the system configuration.
+    '';
+  };
+}
