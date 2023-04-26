From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/doas: add options for sudo shim
Date: Wed, 26 Apr 2023 20:29:59 +0000
Message-ID: <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
In-Reply-To: <228387@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387/commits/eb2b42aea55f6d7225cf9dcbf7ed20384e1e8b2f
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/doas.nix | 82 +++++++++++++++++++--------------
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/doas-sudo-shim.nix  | 31 +++++++++++++
 3 files changed, 79 insertions(+), 35 deletions(-)
 create mode 100644 nixos/tests/doas-sudo-shim.nix

diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index 3d6dd00efb96..2017cae6d00f 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -55,15 +55,20 @@ in
     wheelNeedsPassword = mkOption {
       type = with types; bool;
       default = true;
-      description = lib.mdDoc ''
+      description = mdDoc ''
         Whether users of the `wheel` group must provide a password to
         run commands as super user via {command}`doas`.
       '';
     };
 
+    sudoShim = {
+        enable = mkEnableOption (mdDoc "sudo shim that uses doas");
+        package = mkPackageOptionMD pkgs "doas-sudo-shim" {};
+    };
+
     extraRules = mkOption {
       default = [];
-      description = lib.mdDoc ''
+      description = mdDoc ''
         Define specific rules to be set in the
         {file}`/etc/doas.conf` file. More specific rules should
         come after more general ones in order to yield the expected behavior.
@@ -108,7 +113,7 @@ in
             noPass = mkOption {
               type = with types; bool;
               default = false;
-              description = lib.mdDoc ''
+              description = mdDoc ''
                 If `true`, the user is not required to enter a
                 password.
               '';
@@ -117,7 +122,7 @@ in
             noLog = mkOption {
               type = with types; bool;
               default = false;
-              description = lib.mdDoc ''
+              description = mdDoc ''
                 If `true`, successful executions will not be logged
                 to
                 {manpage}`syslogd(8)`.
@@ -127,7 +132,7 @@ in
             persist = mkOption {
               type = with types; bool;
               default = false;
-              description = lib.mdDoc ''
+              description = mdDoc ''
                 If `true`, do not ask for a password again for some
                 time after the user successfully authenticates.
               '';
@@ -136,7 +141,7 @@ in
             keepEnv = mkOption {
               type = with types; bool;
               default = false;
-              description = lib.mdDoc ''
+              description = mdDoc ''
                 If `true`, environment variables other than those
                 listed in
                 {manpage}`doas(1)`
@@ -147,7 +152,7 @@ in
             setEnv = mkOption {
               type = with types; listOf str;
               default = [];
-              description = lib.mdDoc ''
+              description = mdDoc ''
                 Keep or set the specified variables. Variables may also be
                 removed with a leading '-' or set using
                 `variable=value`. If the first character of
@@ -166,19 +171,19 @@ in
             users = mkOption {
               type = with types; listOf (either str int);
               default = [];
-              description = lib.mdDoc "The usernames / UIDs this rule should apply for.";
+              description = mdDoc "The usernames / UIDs this rule should apply for.";
             };
 
             groups = mkOption {
               type = with types; listOf (either str int);
               default = [];
-              description = lib.mdDoc "The groups / GIDs this rule should apply for.";
+              description = mdDoc "The groups / GIDs this rule should apply for.";
             };
 
             runAs = mkOption {
               type = with types; nullOr str;
               default = null;
-              description = lib.mdDoc ''
+              description = mdDoc ''
                 Which user or group the specified command is allowed to run as.
                 When set to `null` (the default), all users are
                 allowed.
@@ -192,7 +197,7 @@ in
             cmd = mkOption {
               type = with types; nullOr str;
               default = null;
-              description = lib.mdDoc ''
+              description = mdDoc ''
                 The command the user is allowed to run. When set to
                 `null` (the default), all commands are allowed.
 
@@ -205,7 +210,7 @@ in
             args = mkOption {
               type = with types; nullOr (listOf str);
               default = null;
-              description = lib.mdDoc ''
+              description = mdDoc ''
                 Arguments that must be provided to the command. When set to
                 `[]`, the command must be run without any arguments.
               '';
@@ -218,7 +223,7 @@ in
     extraConfig = mkOption {
       type = with types; lines;
       default = "";
-      description = lib.mdDoc ''
+      description = mdDoc ''
         Extra configuration text appended to {file}`doas.conf`. Be aware that
         this option cannot be used to override the behaviour allowing
         passwordless operation for root.
@@ -230,6 +235,12 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.sudoShim.enable && config.security.sudo.enable);
+        message = "security.doas.sudoShim.enable conflicts with security.sudo.enable";
+      }
+    ];
 
     security.doas.extraRules = mkOrder 600 [
       {
@@ -247,6 +258,8 @@ in
 
     environment.systemPackages = [
       cfg.package
+    ] ++ optionals cfg.sudoShim.enable [
+      cfg.sudoShim.package
     ];
 
     security.pam.services.doas = {
@@ -255,31 +268,30 @@ in
     };
 
     environment.etc."doas.conf" = {
-      source = pkgs.runCommand "doas-conf"
-        {
-          src = pkgs.writeText "doas-conf-in" ''
-            # To modify this file, set the NixOS options
-            # `security.doas.extraRules` or `security.doas.extraConfig`. To
-            # completely replace the contents of this file, use
-            # `environment.etc."doas.conf"`.
-
-            # extraRules
-            ${concatStringsSep "\n" (lists.flatten (map mkRule cfg.extraRules))}
-
-            # extraConfig
-            ${cfg.extraConfig}
-
-            # "root" is allowed to do anything.
-            permit nopass keepenv root
-          '';
-          preferLocalBuild = true;
-        }
+      source = pkgs.runCommand "doas-conf" {
+        src = pkgs.writeText "doas-conf-in" ''
+          # To modify this file, set the NixOS options `security.doas.extraRules` or `security.doas.extraConfig`.
+          # To completely replace the contents of this file, use `environment.etc."doas.conf"`.
+
+          # extraRules
+          ${concatStringsSep "\n" (lists.flatten (map mkRule cfg.extraRules))}
+
+          # extraConfig
+          ${cfg.extraConfig}
+
+          # "root" is allowed to do anything.
+          permit nopass keepenv root
+        '';
+        nativeBuildInputs = [ cfg.package ];
+        preferLocalBuild = true;
+      } ''
         # Make sure that the doas.conf file is syntactically valid.
-        "${pkgs.buildPackages.doas}/bin/doas -C $src && cp $src $out";
+        doas -C $src
+        cp $src $out
+      '';
       mode = "0440";
     };
-
   };
 
-  meta.maintainers = with maintainers; [ cole-h ];
+  meta.maintainers = with maintainers; [ cole-h dsuetin ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 723b030072e1..b6664d18798a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -216,6 +216,7 @@ in {
   dnscrypt-wrapper = handleTestOn ["x86_64-linux"] ./dnscrypt-wrapper {};
   dnsdist = handleTest ./dnsdist.nix {};
   doas = handleTest ./doas.nix {};
+  doas-sudo-shim = handleTest ./doas-sudo-shim.nix {};
   docker = handleTestOn ["aarch64-linux" "x86_64-linux"] ./docker.nix {};
   docker-rootless = handleTestOn ["aarch64-linux" "x86_64-linux"] ./docker-rootless.nix {};
   docker-registry = handleTest ./docker-registry.nix {};
diff --git a/nixos/tests/doas-sudo-shim.nix b/nixos/tests/doas-sudo-shim.nix
new file mode 100644
index 000000000000..8c6ecfa2447f
--- /dev/null
+++ b/nixos/tests/doas-sudo-shim.nix
@@ -0,0 +1,31 @@
+# Some tests to ensure doas-sudo-shim is working properly.
+
+import ./make-test-python.nix (
+  { lib, ... }: with lib; {
+    name = "doas-sudo-shim";
+    meta.maintainers = with maintainers; [ dsuetin ];
+
+    nodes.machine = {
+      users.users = {
+        test0 = { isNormalUser = true; extraGroups = [ "wheel" ]; };
+        test1 = { isNormalUser = true; };
+      };
+
+      security.sudo.enable = false;
+
+      security.doas = {
+        enable = true;
+        sudoShim.enable = true;
+        wheelNeedsPassword = false;
+      };
+    };
+
+    testScript = ''
+      with subtest("doas-sudo-shim should work without any options"):
+          machine.succeed("[ $(su test0 -c 'sudo whoami') = 'root' ]")
+
+      with subtest("doas-sudo-shim should work with user option"):
+          machine.succeed("[ $(su test0 -c 'sudo -u test1 whoami') = 'test1' ]")
+    '';
+  }
+)
