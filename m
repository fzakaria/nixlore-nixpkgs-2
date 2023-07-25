From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/modules/mk*Module: give resulting modules meaningful keys
Date: Tue, 25 Jul 2023 00:03:17 +0000
Message-ID: <245274.patch.3c3e64b83add@nixpkgs.nixlore.dev>
In-Reply-To: <245274@nixpkgs.nixlore.dev>
References: <245274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245274/commits/3c3e64b83addeea6070d8f851f9700fcc7176b6e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables us to disable unwanted modules created in this way using
`disabledModules`. This is especially useful, since it is currently
impossible to disable `rename.nix` (#245265), so it is required to get
rid of the offending modules individually.
---
 lib/modules.nix                               |  5 ++-
 lib/tests/modules.sh                          |  5 +++
 .../modules/disable-merged-option-module.nix  | 34 +++++++++++++++++++
 .../modules/disable-removed-option-module.nix | 23 +++++++++++++
 .../modules/disable-renamed-option-module.nix | 22 ++++++++++++
 5 files changed, 88 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/disable-merged-option-module.nix
 create mode 100644 lib/tests/modules/disable-removed-option-module.nix
 create mode 100644 lib/tests/modules/disable-renamed-option-module.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 4966619f6630..4225915e7e6b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1049,7 +1049,8 @@ let
   */
   mkRemovedOptionModule = optionName: replacementInstructions:
     { options, ... }:
-    { options = setAttrByPath optionName (mkOption {
+    { key = "lib/modules.nix#mkRemovedOptionModule-${showOption optionName}";
+      options = setAttrByPath optionName (mkOption {
         visible = false;
         apply = x: throw "The option `${showOption optionName}' can no longer be used since it's been removed. ${replacementInstructions}";
       });
@@ -1134,6 +1135,7 @@ let
   mkMergedOptionModule = from: to: mergeFn:
     { config, options, ... }:
     {
+      key = "lib/modules.nix#mkMergedOptionModule-${lib.concatMapStringsSep "-" showOption from}-to-${showOption to}";
       options = foldl' recursiveUpdate {} (map (path: setAttrByPath path (mkOption {
         visible = false;
         # To use the value in mergeFn without triggering errors
@@ -1224,6 +1226,7 @@ let
       toType = let opt = attrByPath to {} options; in opt.type or (types.submodule {});
     in
     {
+      key = "lib/modules.nix#doRename-${showOption from}-to-${showOption to}";
       options = setAttrByPath from (mkOption {
         inherit visible;
         description = "Alias of {option}`${showOption to}`.";
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 4adbd69effbb..09c13016a26d 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -167,6 +167,11 @@ checkConfigError 'Module ..*disable-module-bad-key.nix. contains a disabledModul
 checkConfigOutput '^true$' 'config.positive.enable' ./disable-module-with-toString-key.nix
 checkConfigOutput '^false$' 'config.negative.enable' ./disable-module-with-toString-key.nix
 
+# Check whether disabling inline modules defined using lib.mk*Module via key works
+checkConfigOutput '^true$' 'config.group.enable' ./disable-removed-option-module.nix
+checkConfigError 'The option .group-a. does not exist.' 'config.group-b.enable' ./disable-renamed-option-module.nix
+checkConfigError 'The option .old-enable-a. does not exist.' 'config.new-enable' ./disable-merged-option-module.nix
+
 # Check _module.args.
 set -- config.enable ./declare-enable.nix ./define-enable-with-custom-arg.nix
 checkConfigError 'while evaluating the module argument .*custom.* in .*define-enable-with-custom-arg.nix.*:' "$@"
diff --git a/lib/tests/modules/disable-merged-option-module.nix b/lib/tests/modules/disable-merged-option-module.nix
new file mode 100644
index 000000000000..82526cd9731d
--- /dev/null
+++ b/lib/tests/modules/disable-merged-option-module.nix
@@ -0,0 +1,34 @@
+{ lib, ... }:
+
+let
+  newOption =
+    { lib, ... }:
+
+    {
+      options.new-enable = lib.mkEnableOption "nothing";
+    };
+
+  mergeOptions =
+    lib.mkMergedOptionModule
+      [
+        [ "old-enable-a" ]
+        [ "old-enable-b" ]
+      ]
+      [ "new-enable" ]
+      (config: config.old-enable-a == true && config.old-enable-b == true);
+in
+
+{
+  imports = [
+    # mkMergedOptionModule would set warnings, so this needs to be imported
+    ./dummy-warnings-module.nix
+    newOption
+    mergeOptions
+  ];
+
+  disabledModules = [
+    { key = "lib/modules.nix#mkMergedOptionModule-old-enable-a-old-enable-b-to-new-enable"; }
+  ];
+
+  config.old-enable-a = true;
+}
diff --git a/lib/tests/modules/disable-removed-option-module.nix b/lib/tests/modules/disable-removed-option-module.nix
new file mode 100644
index 000000000000..1bdca78a3b9a
--- /dev/null
+++ b/lib/tests/modules/disable-removed-option-module.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+
+let
+  optionModule =
+    { lib, ... }:
+
+    {
+      options.group.enable = lib.mkEnableOption "nothing";
+    };
+in
+
+{
+  imports = [
+    (lib.mkRemovedOptionModule [ "group" ] "This message should never show")
+    optionModule
+  ];
+
+  disabledModules = [
+    { key = "lib/modules.nix#mkRemovedOptionModule-group"; }
+  ];
+
+  config.group.enable = true;
+}
diff --git a/lib/tests/modules/disable-renamed-option-module.nix b/lib/tests/modules/disable-renamed-option-module.nix
new file mode 100644
index 000000000000..5603c53ee7f0
--- /dev/null
+++ b/lib/tests/modules/disable-renamed-option-module.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+
+let
+  newOption =
+    { lib, ... }:
+    {
+      options.group-b.enable = lib.mkEnableOption "nothing";
+    };
+in
+
+{
+  imports = [
+    newOption
+    (lib.mkRenamedOptionModule [ "group-a" "enable" ] [ "group-b" "enable" ])
+  ];
+
+  disabledModules = [
+    { key = "lib/modules.nix#doRename-group-a.enable-to-group-b.enable"; }
+  ];
+
+  config.group-a.enable = true;
+}
