From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: ensure PATH is not clobbered for dropin service units
Date: Sun, 10 Sep 2023 11:11:49 +0000
Message-ID: <254378.patch.d584c3f19bdb@nixpkgs.nixlore.dev>
In-Reply-To: <254378@nixpkgs.nixlore.dev>
References: <254378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254378/commits/d584c3f19bdb7502fe814a2851ead4f4a4ed8b62
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix         | 21 +++++++++++--------
 nixos/tests/systemd-as-dropin.nix | 35 +++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 9 deletions(-)
 create mode 100644 nixos/tests/systemd-as-dropin.nix

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 641b47def039..080e20c3e7cf 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -317,16 +317,19 @@ in rec {
     config.environment.PATH = mkIf (config.path != []) "${makeBinPath config.path}:${makeSearchPathOutput "bin" "sbin" config.path}";
   };
 
-  stage2ServiceConfig = {
+  stage2ServiceConfig = { config, ... }: {
     imports = [ serviceConfig ];
-    # Default path for systemd services. Should be quite minimal.
-    config.path = mkAfter [
-      pkgs.coreutils
-      pkgs.findutils
-      pkgs.gnugrep
-      pkgs.gnused
-      systemd
-    ];
+    # Default path for regular systemd services. Should be quite minimal.
+    # Ensure we don't clobber PATH for dropin service units
+    config = mkIf (config.overrideStrategy != "asDropin") {
+      path = mkAfter [
+        pkgs.coreutils
+        pkgs.findutils
+        pkgs.gnugrep
+        pkgs.gnused
+        systemd
+      ];
+    };
   };
 
   stage1ServiceConfig = serviceConfig;
diff --git a/nixos/tests/systemd-as-dropin.nix b/nixos/tests/systemd-as-dropin.nix
new file mode 100644
index 000000000000..4a0cbcd7cfbf
--- /dev/null
+++ b/nixos/tests/systemd-as-dropin.nix
@@ -0,0 +1,35 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+{
+  name = "systemd-as-dropin";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ aanderse ];
+  };
+
+  nodes.machine = { pkgs, lib, ... }: lib.mkMerge [
+    {
+      systemd.services."foo@" = {
+        path = [ pkgs.hello ];
+        serviceConfig.Type = "oneshot";
+        scriptArgs = "%i";
+        script = ''
+          hello -g "Hello, $1!"
+        '';
+      };
+    }
+
+    {
+      systemd.services."foo@bar" = {
+        overrideStrategy = "asDropin";
+      };
+    }
+  ];
+
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    # Ensure PATH is not clobbered for dropin service units
+    machine.succeed("systemctl start foo@bar.service")
+    machine.succeed("systemctl show foo@bar.service | grep Environment | grep ${pkgs.hello}")
+  '';
+})
