From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/power-management: use systemd-sleep features instead of units
Date: Sat, 12 Nov 2022 15:27:25 +0000
Message-ID: <200874.patch.a4e58594b1df@nixpkgs.nixlore.dev>
In-Reply-To: <200874@nixpkgs.nixlore.dev>
References: <200874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200874/commits/a4e58594b1df5e1be2d96ad4ddd0bb529f1445fa
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a deadlock where post-resume.target has After=post-resume.service and post-resume.service runs systemctl try-restart post-resume.target the systemctl call cannot complete if post-resume.target was already queued at that time.
---
 nixos/modules/config/power-management.nix | 77 +++++++++++++----------
 1 file changed, 44 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index e7fd02920e0d..86c69f0ce4b5 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
@@ -43,6 +43,8 @@ in
             Commands executed when the machine powers up.  That is,
             they're executed both when the system first boots and when
             it resumes from suspend or hibernation.
+            `$GOAL` contains either `suspend`, `hibernate`, `hybrid-sleep`, `suspend-then-hibernate` or `off`.
+            `$SYSTEMD_SLEEP_ACTION` is identical to `$GOAL` except when `$GOAL` is `suspend-then-hibernate` where it refines it by either `suspend`, `hibernate`, or `suspend-after-failed-hibernate`.
           '';
       };
 
@@ -57,6 +59,8 @@ in
             Commands executed when the machine powers down.  That is,
             they're executed both when the system shuts down and when
             it goes to suspend or hibernation.
+            `$GOAL` contains either `suspend`, `hibernate`, `hybrid-sleep`, `suspend-then-hibernate` or `off`.
+            `$SYSTEMD_SLEEP_ACTION` is identical to `$GOAL` except when `$GOAL` is `suspend-then-hibernate` where it refines it by either `suspend`, `hibernate`, or `suspend-after-failed-hibernate`.
           '';
       };
 
@@ -68,39 +72,46 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
-
-    systemd.targets.post-resume = {
-      description = "Post-Resume Actions";
-      requires = [ "post-resume.service" ];
-      after = [ "post-resume.service" ];
-      wantedBy = [ "sleep.target" ];
-      unitConfig.StopWhenUnneeded = true;
-    };
-
-    # Service executed before suspending/hibernating.
-    systemd.services.pre-sleep =
-      { description = "Pre-Sleep Actions";
-        wantedBy = [ "sleep.target" ];
-        before = [ "sleep.target" ];
-        script =
-          ''
-            ${cfg.powerDownCommands}
-          '';
-        serviceConfig.Type = "oneshot";
+    # this file will be executed by system-sleep.service
+    environment.etc."systemd/system-sleep/nixos-sleep.sh".source = pkgs.writeShellScript "nixos-sleep.sh" ''
+      set +e
+      export GOAL="$2"
+      if [[ "$2" = "off" ]]; then
+        export SYSTEMD_SLEEP_ACTION=off
+      fi
+      case "$1" in
+        pre)
+          ${cfg.powerDownCommands}
+          ;;
+        post)
+          ${cfg.powerUpCommands}
+          case "$SYSTEMD_SLEEP_ACTION" in
+            suspend|suspend-after-failed-hibernate)
+              ${cfg.resumeCommands}
+              ;;
+            *)
+          esac
+          ;;
+        *)
+          echo "/etc/systemd/system-sleep/nixos-sleep.sh called with unexpected argument $@"
+        esac
+    '';
+    # system-suspend.service and co do not handle bootup and poweroff
+    systemd.services.bootup-commands = {
+      after = [ "multi-user.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = [ "/etc/systemd/system-sleep/nixos-sleep.sh post off" ];
+        Type = "oneshot";
       };
-
-    systemd.services.post-resume =
-      { description = "Post-Resume Actions";
-        after = [ "suspend.target" "hibernate.target" "hybrid-sleep.target" "suspend-then-hibernate.target" ];
-        script =
-          ''
-            /run/current-system/systemd/bin/systemctl try-restart --no-block post-resume.target
-            ${cfg.resumeCommands}
-            ${cfg.powerUpCommands}
-          '';
-        serviceConfig.Type = "oneshot";
+    };
+    systemd.services.poweroff-commands = rec {
+      before = wantedBy;
+      wantedBy = [ "halt.target" "poweroff.target" "reboot.target" ];
+      serviceConfig = {
+        ExecStart = [ "/etc/systemd/system-sleep/nixos-sleep.sh pre off" ];
+        Type = "oneshot";
       };
-
+    };
   };
-
 }
