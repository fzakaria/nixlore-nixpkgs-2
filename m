From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bunch of small fixups, start test rewrite
Date: Sun, 09 Jan 2022 15:35:11 +0000
Message-ID: <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
In-Reply-To: <154154@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154/commits/0a6a1fbf533487f739a15d60623a7c199a92f453
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-unit-options.nix | 15 +++++++-----
 nixos/lib/utils.nix                |  2 +-
 nixos/tests/systemd-commands.nix   | 29 +++++++++++++++++++++++
 nixos/tests/systemd-escaping.nix   | 37 ------------------------------
 4 files changed, 39 insertions(+), 44 deletions(-)
 create mode 100644 nixos/tests/systemd-commands.nix
 delete mode 100644 nixos/tests/systemd-escaping.nix

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 69696fe7d042..00db575de759 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -1,4 +1,4 @@
-{ lib, systemdUtils }:
+{ pkgs, lib, systemdUtils }:
 
 with systemdUtils.lib;
 with lib;
@@ -235,7 +235,7 @@ in rec {
     name = "systemdCommandExpansion";
     description = "systemd-expanded string";
     check = x: isAttrs x && elem (attrNames x) [ ["env"] ["substitute"] ];
-    merge = mergeOneOption;
+    merge = mergeEqualOption;
   };
 
   serviceCommandType = types.submodule ({ config, options, ... }: {
@@ -259,7 +259,7 @@ in rec {
 
       unrestricted = mkOption {
         default = null;
-        type = with types; nullOr (enum [ "all" "credentials" ]);
+        type = with types; enum [ null "all" "credentials" ];
         description = ''
           If "all": run this command with full privileges, regardless of configured
           privilege restrictions (equivalent to the system "+" command prefix).
@@ -270,7 +270,7 @@ in rec {
       };
 
       exe = mkOption {
-        type = with types; nullOr str;
+        type = with types; nullOr path;
         description = ''
           Command to run. Mutually exclusive with `script`.
         '';
@@ -294,13 +294,16 @@ in rec {
           To expand an environment variable `X` use `{ env = "X"; }`.
 
           To apply all systemd substitutions to a string use `{ substitute = "..."; }`.
+          See "Specifiers" in <literal>man systemd.unit</literal> for `%` syntax and
+          "Command Lines" in <literal>man systemd.service</literal> for environment
+          variable expansion.
         '';
       };
     };
 
     config = {
       exe = mkIf (config.script != null)
-        (mkDerivedConfig (options.script) builtins.toFile);
+        (mkDerivedConfig options.script (pkgs.writeScript "script"));
     };
   });
 
@@ -439,7 +442,7 @@ in rec {
       default = [ ];
       description = ''
         Commands executed after the service's main process
-        has exited.Mutually exclusive with postStop.
+        has exited. Mutually exclusive with postStop.
       '';
     };
 
diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index ea9b45d26626..a97db3633469 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -185,6 +185,6 @@ rec {
 
   systemdUtils = {
     lib = import ./systemd-lib.nix { inherit lib config pkgs; };
-    unitOptions = import ./systemd-unit-options.nix { inherit lib systemdUtils; };
+    unitOptions = import ./systemd-unit-options.nix { inherit pkgs lib systemdUtils; };
   };
 }
diff --git a/nixos/tests/systemd-commands.nix b/nixos/tests/systemd-commands.nix
new file mode 100644
index 000000000000..7bb86b90732c
--- /dev/null
+++ b/nixos/tests/systemd-commands.nix
@@ -0,0 +1,29 @@
+{ pkgs, ... }:
+
+let
+  args = [ "a%Nything" "lang=\${LANG}" ";" "/bin/sh -c date" { substitute = "%i \${ENV}"; } ];
+  module = {
+    boot.isContainer = true;
+    systemd.services.echo = {
+      startCommands = [{
+        script = ''
+          for s in "$@"; do
+            printf '%s\n' "$s"
+          done
+        '';
+        inherit args;
+      }];
+    };
+  };
+  eval = import ../lib/eval-config.nix {
+    system = builtins.currentSystem;
+    modules = [ module ];
+  };
+in
+
+pkgs.runCommand "systemd-escaping" {
+  expected = ''script  "a%%Nything" "lang=''$''${LANG}" ";" "/bin/sh -c date" %i ''${ENV}'';
+} ''
+  grep -qF "$expected" < ${eval.config.system.build.units."echo.service".unit}/echo.service
+  touch $out
+''
diff --git a/nixos/tests/systemd-escaping.nix b/nixos/tests/systemd-escaping.nix
deleted file mode 100644
index 15a733fd4378..000000000000
--- a/nixos/tests/systemd-escaping.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ... }:
-
-let
-  echoAll = pkgs.writeScript "echo-all" ''
-    #! ${pkgs.runtimeShell}
-    for s in "$@"; do
-      printf '%s\n' "$s"
-    done
-  '';
-  # deliberately using a local empty file instead of pkgs.emptyFile to have
-  # a non-store path in the test
-  args = [ "a%Nything" "lang=\${LANG}" ";" "/bin/sh -c date" ./empty-file ];
-in
-{
-  name = "systemd-escaping";
-
-  machine = { pkgs, lib, utils, ... }: {
-    systemd.services.echo =
-      { description = "Echo to the journal";
-        serviceConfig.Type = "oneshot";
-        serviceConfig.ExecStart = ''
-          ${echoAll} ${utils.escapeSystemdExecArgs args}
-        '';
-      };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("multi-user.target")
-    machine.succeed("systemctl start echo.service")
-    logs = machine.succeed("journalctl -u echo.service -o cat")
-    assert "a%Nything" in logs
-    assert "lang=''${LANG}" in logs
-    assert ";" in logs
-    assert "/bin/sh -c date" in logs
-    assert "/nix/store/ij3gw72f4n5z4dz6nnzl1731p9kmjbwr-empty-file" in logs
-  '';
-})
