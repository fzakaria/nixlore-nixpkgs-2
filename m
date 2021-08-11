From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: Allow creation of unit directories
Date: Wed, 11 Aug 2021 18:36:47 +0000
Message-ID: <133532.patch.c70a466d21fb@nixpkgs.nixlore.dev>
In-Reply-To: <133532@nixpkgs.nixlore.dev>
References: <133532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133532/commits/c70a466d21fbd72f73cfc263e93f967e79953e73
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch allows creation of files like
/etc/systemd/system/user-.slice.d/limits.conf with

    systemd.units."user-.slice.d/limits.conf" = {
      text = ''
        [Slice]
        CPUAccounting=yes
        CPUQuota=50%
      '';
    };

which previously threw an error

Also renames the systemd-unit-path test to sytsemd-misc, and extends it to
test that `systemd.units` can handle directories. In this case we make
sure that resource limits specified in user slices apply.
---
 nixos/lib/systemd-lib.nix         | 10 +++--
 nixos/tests/all-tests.nix         |  2 +-
 nixos/tests/systemd-misc.nix      | 62 +++++++++++++++++++++++++++++++
 nixos/tests/systemd-unit-path.nix | 47 -----------------------
 4 files changed, 69 insertions(+), 52 deletions(-)
 create mode 100644 nixos/tests/systemd-misc.nix
 delete mode 100644 nixos/tests/systemd-unit-path.nix

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index a472d97f5cc7..37900b0b16f6 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -23,8 +23,9 @@ in rec {
           inherit (unit) text;
         }
         ''
-          mkdir -p $out
-          echo -n "$text" > $out/${shellEscape name}
+          name=${shellEscape name}
+          mkdir -p "$out/$(dirname "$name")"
+          echo -n "$text" > "$out/$name"
         ''
     else
       pkgs.runCommand "unit-${mkPathSafeName name}-disabled"
@@ -32,8 +33,9 @@ in rec {
           allowSubstitutes = false;
         }
         ''
-          mkdir -p $out
-          ln -s /dev/null $out/${shellEscape name}
+          name=${shellEscape name}
+          mkdir -p "$out/$(dirname "$name")"
+          ln -s /dev/null "$out/$name"
         '';
 
   boolValues = [true false "yes" "no"];
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8d54f78a9481..5105890029bb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -518,7 +518,7 @@ in
   systemd-networkd-vrf = handleTest ./systemd-networkd-vrf.nix {};
   systemd-nspawn = handleTest ./systemd-nspawn.nix {};
   systemd-timesyncd = handleTest ./systemd-timesyncd.nix {};
-  systemd-unit-path = handleTest ./systemd-unit-path.nix {};
+  systemd-misc = handleTest ./systemd-misc.nix {};
   taskserver = handleTest ./taskserver.nix {};
   teeworlds = handleTest ./teeworlds.nix {};
   telegraf = handleTest ./telegraf.nix {};
diff --git a/nixos/tests/systemd-misc.nix b/nixos/tests/systemd-misc.nix
new file mode 100644
index 000000000000..e416baa8b5f5
--- /dev/null
+++ b/nixos/tests/systemd-misc.nix
@@ -0,0 +1,62 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+let
+  exampleScript = pkgs.writeTextFile {
+    name = "example.sh";
+    text = ''
+      #! ${pkgs.runtimeShell} -e
+
+      while true; do
+          echo "Example script running" >&2
+          ${pkgs.coreutils}/bin/sleep 1
+      done
+    '';
+    executable = true;
+  };
+
+  unitFile = pkgs.writeTextFile {
+    name = "example.service";
+    text = ''
+      [Unit]
+      Description=Example systemd service unit file
+
+      [Service]
+      ExecStart=${exampleScript}
+
+      [Install]
+      WantedBy=multi-user.target
+    '';
+  };
+in
+{
+  name = "systemd-misc";
+
+  machine = { pkgs, lib, ... }: {
+    boot.extraSystemdUnitPaths = [ "/etc/systemd-rw/system" ];
+
+    users.users.limited = {
+      isNormalUser = true;
+      uid = 1000;
+    };
+
+    systemd.units."user-1000.slice.d/limits.conf" = {
+      text = ''
+        [Slice]
+        TasksAccounting=yes
+        TasksMax=100
+      '';
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("mkdir -p /etc/systemd-rw/system")
+    machine.succeed(
+        "cp ${unitFile} /etc/systemd-rw/system/example.service"
+    )
+    machine.succeed("systemctl start example.service")
+    machine.succeed("systemctl status example.service | grep 'Active: active'")
+
+    machine.succeed("systemctl show --property TasksMax --value user-1000.slice | grep 100")
+  '';
+})
diff --git a/nixos/tests/systemd-unit-path.nix b/nixos/tests/systemd-unit-path.nix
deleted file mode 100644
index 5998a187188a..000000000000
--- a/nixos/tests/systemd-unit-path.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ... }:
-
-let
-  exampleScript = pkgs.writeTextFile {
-    name = "example.sh";
-    text = ''
-      #! ${pkgs.runtimeShell} -e
-
-      while true; do
-          echo "Example script running" >&2
-          ${pkgs.coreutils}/bin/sleep 1
-      done
-    '';
-    executable = true;
-  };
-
-  unitFile = pkgs.writeTextFile {
-    name = "example.service";
-    text = ''
-      [Unit]
-      Description=Example systemd service unit file
-
-      [Service]
-      ExecStart=${exampleScript}
-
-      [Install]
-      WantedBy=multi-user.target
-    '';
-  };
-in
-{
-  name = "systemd-unit-path";
-
-  machine = { pkgs, lib, ... }: {
-    boot.extraSystemdUnitPaths = [ "/etc/systemd-rw/system" ];
-  };
-
-  testScript = ''
-    machine.wait_for_unit("multi-user.target")
-    machine.succeed("mkdir -p /etc/systemd-rw/system")
-    machine.succeed(
-        "cp ${unitFile} /etc/systemd-rw/system/example.service"
-    )
-    machine.succeed("systemctl start example.service")
-    machine.succeed("systemctl status example.service | grep 'Active: active'")
-  '';
-})
