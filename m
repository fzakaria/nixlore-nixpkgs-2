From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] borgbackup: add check service
Date: Mon, 13 Jun 2022 08:22:07 +0000
Message-ID: <177486.patch.77adb9b68359@nixpkgs.nixlore.dev>
In-Reply-To: <177486@nixpkgs.nixlore.dev>
References: <177486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177486/commits/77adb9b683593d5d2d7bc77c9d2475ef03b6055c
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For each defined job, define a unit and a weekly timer that checks the
associated repo.
---
 nixos/modules/services/backup/borgbackup.nix | 23 +++++++++++++++++++-
 nixos/tests/borgbackup.nix                   |  2 ++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 4c9ddfe4674b..b8c501794257 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -113,6 +113,25 @@ let
       after = optional (cfg.persistentTimer && !isLocalPath cfg.repo) "network-online.target";
     };
 
+  mkCheckService = name: cfg: nameValuePair "borgbackup-check-${name}" rec {
+      description = "Check BorgBackup repository ${name}";
+      after = [ "borgbackup-job-${name}" ];
+      conflicts = after;
+      path = with pkgs; [ borgbackup openssh ];
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        CPUSchedulingPolicy = "idle";
+        IOSchedulingClass = "idle";
+        ReadWritePaths = mkIf (isLocalPath cfg.repo) [ cfg.repo ];
+        ExecStart = "${pkgs.borgbackup}/bin/borg check";
+      };
+      environment = {
+        BORG_REPO = cfg.repo;
+      } // (mkPassEnv cfg) // cfg.environment;
+      startAt = "weekly";
+    };
+
   # utility function around makeWrapper
   mkWrapperDrv = {
       original, name, set ? {}
@@ -717,7 +736,9 @@ in {
         # A job named "foo" is mapped to systemd.services.borgbackup-job-foo
         mapAttrs' mkBackupService jobs
         # A repo named "foo" is mapped to systemd.services.borgbackup-repo-foo
-        // mapAttrs' mkRepoService repos;
+        // mapAttrs' mkRepoService repos
+        # A job named "foo" is mapped to systemd.services.borgbackup-check-foo
+        // mapAttrs' mkCheckService jobs;
 
       # A job named "foo" is mapped to systemd.timers.borgbackup-job-foo
       # only generate the timer if interval (startAt) is set
diff --git a/nixos/tests/borgbackup.nix b/nixos/tests/borgbackup.nix
index d3cd6c66bfeb..5b2a8118f114 100644
--- a/nixos/tests/borgbackup.nix
+++ b/nixos/tests/borgbackup.nix
@@ -170,6 +170,8 @@ in {
         client.wait_for_unit("network.target")
         client.systemctl("start --wait borgbackup-job-remote")
         client.fail("systemctl is-failed borgbackup-job-remote")
+        client.systemctl("start --wait borgbackup-check-remote")
+        client.fail("systemctl is-failed borgbackup-check-remote")
 
         # Make sure we can't access repos other than the specified one
         client.fail("{} list borg\@server:wrong".format(borg))
