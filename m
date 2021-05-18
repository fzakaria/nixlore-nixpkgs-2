From: "blargg" <tomjankauski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: Add a persistent option.
Date: Tue, 18 May 2021 02:11:42 +0000
Message-ID: <123434.patch.4287db9bdfa7@nixpkgs.nixlore.dev>
In-Reply-To: <123434@nixpkgs.nixlore.dev>
References: <123434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123434/commits/4287db9bdfa714ada8b4cb34e91d52d0ded375ab
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Persistent starts the backup service on power on if it was missed while
the system was powered down, for example.
---
 nixos/modules/services/backup/borgbackup.nix | 23 ++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 18fb29fd72a5..561877e6167d 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -98,6 +98,13 @@ let
       inherit (cfg) startAt;
     };
 
+    mkBackupTimers = name: cfg:
+      nameValuePair "borgbackup-job-${name}" {
+        timerConfig = {
+          Persistent = cfg.persistent;
+        };
+      };
+
   # utility function around makeWrapper
   mkWrapperDrv = {
       original, name, set ? {}
@@ -293,6 +300,19 @@ in {
             '';
           };
 
+          persistent = mkOption {
+            default = true;
+            type = types.bool;
+            example = false;
+            description = ''
+              If true, when the timer is activated, the service unit is
+              triggered immediately if it would have been triggered at least
+              once during the time when the timer was inactive. This is useful
+              to catch up on missed runs of the backup when the system was
+              powered down.
+            '';
+          };
+
           user = mkOption {
             type = types.str;
             description = ''
@@ -669,6 +689,9 @@ in {
         # A repo named "foo" is mapped to systemd.services.borgbackup-repo-foo
         // mapAttrs' mkRepoService repos;
 
+      # A job named "foo" is mapped to systemd.timers.borgbackup-job-foo
+      systemd.timers = mapAttrs' mkBackupTimers jobs;
+
       users = mkMerge (mapAttrsToList mkUsersConfig repos);
 
       environment.systemPackages = with pkgs; [ borgbackup ] ++ (mapAttrsToList mkBorgWrapper jobs);
