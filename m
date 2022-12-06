From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Rename module to services.mdcheck
Date: Tue, 06 Dec 2022 00:27:49 +0000
Message-ID: <204713.patch.b0f1bebc7c9e@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713/commits/b0f1bebc7c9e5a70bb54139c19639086dbecbc97
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/raid/swraid.nix      | 62 ---------------------
 nixos/modules/module-list.nix               |  2 +-
 nixos/modules/services/hardware/mdcheck.nix | 62 +++++++++++++++++++++
 nixos/tests/all-tests.nix                   |  2 +-
 nixos/tests/mdcheck.nix                     | 53 ++++++++++++++++++
 nixos/tests/swraid.nix                      | 53 ------------------
 6 files changed, 117 insertions(+), 117 deletions(-)
 delete mode 100644 nixos/modules/hardware/raid/swraid.nix
 create mode 100644 nixos/modules/services/hardware/mdcheck.nix
 create mode 100644 nixos/tests/mdcheck.nix
 delete mode 100644 nixos/tests/swraid.nix

diff --git a/nixos/modules/hardware/raid/swraid.nix b/nixos/modules/hardware/raid/swraid.nix
deleted file mode 100644
index 80b5fcc76956..000000000000
--- a/nixos/modules/hardware/raid/swraid.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.hardware.raid.swraid.monitor;
-in
-{
-  options.hardware.raid.swraid.monitor = {
-    enable = mkEnableOption (lib.mdDoc ''
-      This option enables mdcheck timers that run regular full scrubs of the
-      md devices.  These processes can also cause high I/O utilization; the
-      configuration option `boot.kernel.sysctl."dev.raid.speed_limit_max"`
-      can be used to limit the I/O utilization of the mdcheck processes.
-    '');
-
-    checkStart = mkOption {
-      type = types.str;
-      default = "Sun *-*-1..7 1:00:00";
-      description = lib.mdDoc ''
-        systemd OnCalendar expression for when to start an mdcheck operation.
-        The default is to begin on the first Sunday of every month at 1am.
-      '';
-    };
-
-    checkDuration = mkOption {
-      type = types.str;
-      default = "6 hours";
-      description = lib.mdDoc ''
-        When mdcheck starts to execute, this option controls how long should
-        be spent on the scrub operation before stopping.  The default
-        configuration is to scrub for 6 hours, then pause.
-
-        The format of this string must be understood by `date --date`.
-      '';
-    };
-
-    checkContinue = mkOption {
-      type = types.str;
-      default = "1:05:00";
-      description = lib.mdDoc ''
-        systemd OnCalendar expression for when to continue an in-progress
-        mdcheck operation that was paused after `duration` time passed.  The
-        default is to start at 1:05am every day.  If there is no in-progress
-        operation then nothing will be started.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    systemd.timers.mdcheck_start = {
-      wantedBy = [ "timers.target" ];
-      timerConfig.OnCalendar = cfg.checkStart;
-    };
-    systemd.timers.mdcheck_continue = {
-      wantedBy = [ "timers.target" ];
-      timerConfig.OnCalendar = cfg.checkContinue;
-    };
-    systemd.services.mdcheck_start.environment.MDADM_CHECK_DURATION = cfg.checkDuration;
-    systemd.services.mdcheck_continue.environment.MDADM_CHECK_DURATION = cfg.checkDuration;
-  };
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 899d6eb25029..a562e7b8de95 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -76,7 +76,6 @@
   ./hardware/pcmcia.nix
   ./hardware/printers.nix
   ./hardware/raid/hpsa.nix
-  ./hardware/raid/swraid.nix
   ./hardware/rtl-sdr.nix
   ./hardware/saleae-logic.nix
   ./hardware/steam-hardware.nix
@@ -469,6 +468,7 @@
   ./services/hardware/kanata.nix
   ./services/hardware/lcd.nix
   ./services/hardware/lirc.nix
+  ./services/hardware/mdcheck.nix
   ./services/hardware/nvidia-optimus.nix
   ./services/hardware/openrgb.nix
   ./services/hardware/pcscd.nix
diff --git a/nixos/modules/services/hardware/mdcheck.nix b/nixos/modules/services/hardware/mdcheck.nix
new file mode 100644
index 000000000000..a247de27b630
--- /dev/null
+++ b/nixos/modules/services/hardware/mdcheck.nix
@@ -0,0 +1,62 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.mdcheck;
+in
+{
+  options.services.mdcheck = {
+    enable = mkEnableOption (lib.mdDoc ''
+      This option enables mdcheck timers that run regular full scrubs of the
+      md devices.  These processes can also cause high I/O utilization; the
+      configuration option `boot.kernel.sysctl."dev.raid.speed_limit_max"`
+      can be used to limit the I/O utilization of the mdcheck processes.
+    '');
+
+    checkStart = mkOption {
+      type = types.str;
+      default = "Sun *-*-1..7 1:00:00";
+      description = lib.mdDoc ''
+        systemd OnCalendar expression for when to start an mdcheck operation.
+        The default is to begin on the first Sunday of every month at 1am.
+      '';
+    };
+
+    checkDuration = mkOption {
+      type = types.str;
+      default = "6 hours";
+      description = lib.mdDoc ''
+        When mdcheck starts to execute, this option controls how long should
+        be spent on the scrub operation before stopping.  The default
+        configuration is to scrub for 6 hours, then pause.
+
+        The format of this string must be understood by `date --date`.
+      '';
+    };
+
+    checkContinue = mkOption {
+      type = types.str;
+      default = "1:05:00";
+      description = lib.mdDoc ''
+        systemd OnCalendar expression for when to continue an in-progress
+        mdcheck operation that was paused after `duration` time passed.  The
+        default is to start at 1:05am every day.  If there is no in-progress
+        operation then nothing will be started.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.timers.mdcheck_start = {
+      wantedBy = [ "timers.target" ];
+      timerConfig.OnCalendar = cfg.checkStart;
+    };
+    systemd.timers.mdcheck_continue = {
+      wantedBy = [ "timers.target" ];
+      timerConfig.OnCalendar = cfg.checkContinue;
+    };
+    systemd.services.mdcheck_start.environment.MDADM_CHECK_DURATION = cfg.checkDuration;
+    systemd.services.mdcheck_continue.environment.MDADM_CHECK_DURATION = cfg.checkDuration;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 44fa689aafdb..a76688ae99d9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -369,6 +369,7 @@ in {
   matrix-conduit = handleTest ./matrix/conduit.nix {};
   matrix-synapse = handleTest ./matrix/synapse.nix {};
   mattermost = handleTest ./mattermost.nix {};
+  mdcheck = handleTest ./mdcheck.nix {};
   mediatomb = handleTest ./mediatomb.nix {};
   mediawiki = handleTest ./mediawiki.nix {};
   meilisearch = handleTest ./meilisearch.nix {};
@@ -600,7 +601,6 @@ in {
   swap-partition = handleTest ./swap-partition.nix {};
   sway = handleTest ./sway.nix {};
   switchTest = handleTest ./switch-test.nix {};
-  swraid = handleTest ./swraid.nix {};
   sympa = handleTest ./sympa.nix {};
   syncthing = handleTest ./syncthing.nix {};
   syncthing-init = handleTest ./syncthing-init.nix {};
diff --git a/nixos/tests/mdcheck.nix b/nixos/tests/mdcheck.nix
new file mode 100644
index 000000000000..4d5ea9941467
--- /dev/null
+++ b/nixos/tests/mdcheck.nix
@@ -0,0 +1,53 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "mdcheck";
+  meta = { };
+
+  nodes.machine = { pkgs, lib, ... }:
+    {
+      virtualisation = {
+        emptyDiskImages = [ 16 16 16 ];
+      };
+      boot.initrd = {
+        services.swraid = {
+          enable = true;
+          mdadmConf = ''
+            ARRAY /dev/md0 devices=/dev/vdb,/dev/vdc,/dev/vdd
+          '';
+        };
+      };
+      services.mdcheck.enable = true;
+    };
+
+  testScript = ''
+    machine.require_unit_state("mdcheck_start.timer", "active")
+    machine.require_unit_state("mdcheck_start.service", "inactive")
+    machine.require_unit_state("mdcheck_continue.timer", "active")
+    machine.require_unit_state("mdcheck_continue.service", "inactive")
+
+    # ensure timers don't interfere with test script
+    machine.systemctl("disable mdcheck_start.timer")
+    machine.systemctl("disable mdcheck_continue.timer")
+
+    # Create a raid
+    machine.succeed("mdadm --create --force /dev/md0 -n 3 --level=raid5 /dev/vdb /dev/vdc /dev/vdd")
+    machine.wait_until_succeeds('[[ "$(cat /sys/devices/virtual/block/md0/md/sync_action)" = "idle" ]]')
+
+    # Reboot to ensure last_sync_action is cleared to none
+    machine.shutdown()
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    last_sync_action = machine.succeed("cat /sys/devices/virtual/block/md0/md/last_sync_action")
+    if last_sync_action.strip() != "none":
+      raise Exception("last_sync_action expected none, but was %s" % last_sync_action)
+
+    # note: mdcheck takes at least 2 minutes even though the check operation is
+    # a few seconds; the mdcheck script only checks the array status every 2 min
+    machine.systemctl("start mdcheck_start.service")
+    machine.require_unit_state("mdcheck_start.service", "inactive") # not failed
+
+    last_sync_action = machine.succeed("cat /sys/devices/virtual/block/md0/md/last_sync_action")
+    if last_sync_action.strip() != "check":
+      raise Exception("last_sync_action expected check, but was %s" % last_sync_action)
+  '';
+})
diff --git a/nixos/tests/swraid.nix b/nixos/tests/swraid.nix
deleted file mode 100644
index 2fe9e4ba43d6..000000000000
--- a/nixos/tests/swraid.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
-  name = "swraid";
-  meta = { };
-
-  nodes.machine = { pkgs, lib, ... }:
-    {
-      virtualisation = {
-        emptyDiskImages = [ 16 16 16 ];
-      };
-      boot.initrd = {
-        services.swraid = {
-          enable = true;
-          mdadmConf = ''
-            ARRAY /dev/md0 devices=/dev/vdb,/dev/vdc,/dev/vdd
-          '';
-        };
-      };
-      hardware.raid.swraid.monitor.enable = true;
-    };
-
-  testScript = ''
-    machine.require_unit_state("mdcheck_start.timer", "active")
-    machine.require_unit_state("mdcheck_start.service", "inactive")
-    machine.require_unit_state("mdcheck_continue.timer", "active")
-    machine.require_unit_state("mdcheck_continue.service", "inactive")
-
-    # ensure timers don't interfere with test script
-    machine.systemctl("disable mdcheck_start.timer")
-    machine.systemctl("disable mdcheck_continue.timer")
-
-    # Create a raid
-    machine.succeed("mdadm --create --force /dev/md0 -n 3 --level=raid5 /dev/vdb /dev/vdc /dev/vdd")
-    machine.wait_until_succeeds('[[ "$(cat /sys/devices/virtual/block/md0/md/sync_action)" = "idle" ]]')
-
-    # Reboot to ensure last_sync_action is cleared to none
-    machine.shutdown()
-    machine.start()
-    machine.wait_for_unit("multi-user.target")
-
-    last_sync_action = machine.succeed("cat /sys/devices/virtual/block/md0/md/last_sync_action")
-    if last_sync_action.strip() != "none":
-      raise Exception("last_sync_action expected none, but was %s" % last_sync_action)
-
-    # note: mdcheck takes at least 2 minutes even though the check operation is
-    # a few seconds; the mdcheck script only checks the array status every 2 min
-    machine.systemctl("start mdcheck_start.service")
-    machine.require_unit_state("mdcheck_start.service", "inactive") # not failed
-
-    last_sync_action = machine.succeed("cat /sys/devices/virtual/block/md0/md/last_sync_action")
-    if last_sync_action.strip() != "check":
-      raise Exception("last_sync_action expected check, but was %s" % last_sync_action)
-  '';
-})
