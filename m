From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/borgbackup: Add persistent and randomizedDelay
Date: Wed, 30 Sep 2020 20:15:44 +0000
Message-ID: <99196.patch.3eb360f35eac@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196/commits/3eb360f35eac99a3584d0a748cd1fa4a5ced167d
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A persistent timer is useful if your machine is regularly turned off
around scheduled backup times.

It's useful to randomly delay the backup timers especially when they are
persistent because they tend to bunch together when powering up your
machine.

I've renamed the `persistentTimer` option to be in line with other NixOS
options like `nix.gc.persistent` and `systemd.timer` terminology.

I've renamed `mkBackupTimers` to the singular because the plural is
deceptive, the function only ever generates a config for a single timer.
I also alphabetized the attrsets here and for the options, excepting
`type` as seems to be the convention.
---
 nixos/modules/services/backup/borgbackup.nix | 51 ++++++++++++--------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index ecf38e755a99..744f54d76bfc 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -103,16 +103,17 @@ let
       } // (mkPassEnv cfg) // cfg.environment;
     };
 
-  mkBackupTimers = name: cfg:
+  mkBackupTimer = name: cfg:
     nameValuePair "borgbackup-job-${name}" {
+      # if remote-backup wait for network
+      after = optional (cfg.persistent && !isLocalPath cfg.repo) "network-online.target";
       description = "BorgBackup job ${name} timer";
-      wantedBy = [ "timers.target" ];
       timerConfig = {
-        Persistent = cfg.persistentTimer;
         OnCalendar = cfg.startAt;
+        Persistent = cfg.persistent;
+        RandomizedDelaySec = cfg.randomizedDelaySec;
       };
-      # if remote-backup wait for network
-      after = optional (cfg.persistentTimer && !isLocalPath cfg.repo) "network-online.target";
+      wantedBy = [ "timers.target" ];
     };
 
   # utility function around makeWrapper
@@ -319,6 +320,30 @@ in {
             example = "-u +%s";
           };
 
+          persistent = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Set the <literal>persistent</literal> option for the
+              <citerefentry><refentrytitle>systemd.timer</refentrytitle>
+              <manvolnum>5</manvolnum></citerefentry>
+              which triggers the backup immediately if the last trigger
+              was missed (e.g. if the system was powered down).
+            '';
+            example = true;
+          };
+
+          randomizedDelaySec = mkOption {
+            type = types.str;
+            default = "0";
+            description = ''
+              Backups are delayed by a uniformly random amount of time up to
+              the value. Useful to stagger remote backups on a weak network
+              connection.
+            '';
+            example = "5 min";
+          };
+
           restartSec = mkOption {
             type = with types; nullOr (either str (listOf str));
             default = null;
@@ -330,6 +355,7 @@ in {
               If you do not want a failed backup to restart
               automatically, use <literal>null</literal>.
             '';
+            example = "10 min";
           };
 
           startAt = mkOption {
@@ -347,19 +373,6 @@ in {
             '';
           };
 
-          persistentTimer = mkOption {
-            default = false;
-            type = types.bool;
-            example = true;
-            description = ''
-              Set the <literal>persistentTimer</literal> option for the
-              <citerefentry><refentrytitle>systemd.timer</refentrytitle>
-              <manvolnum>5</manvolnum></citerefentry>
-              which triggers the backup immediately if the last trigger
-              was missed (e.g. if the system was powered down).
-            '';
-          };
-
           user = mkOption {
             type = types.str;
             description = ''
@@ -736,7 +749,7 @@ in {
 
       # A job named "foo" is mapped to systemd.timers.borgbackup-job-foo
       # only generate the timer if interval (startAt) is set
-      systemd.timers = mapAttrs' mkBackupTimers (filterAttrs (_: cfg: cfg.startAt != []) jobs);
+      systemd.timers = mapAttrs' mkBackupTimer (filterAttrs (_: cfg: cfg.startAt != []) jobs);
 
       users = mkMerge (mapAttrsToList mkUsersConfig repos);
 
