From: "cwyc" <16950437+cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restic: allow timer to be disabled
Date: Sat, 12 Mar 2022 20:36:55 +0000
Message-ID: <163897.patch.9ef5e8f453c4@nixpkgs.nixlore.dev>
In-Reply-To: <163897@nixpkgs.nixlore.dev>
References: <163897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163897/commits/9ef5e8f453c4c00569f02870cd364a5eb3f10ded
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed `timerConfig` to give the option not to set a systemd timer.
Useful if the unit is to be triggered manually or by other tools.
---
 nixos/modules/services/backup/restic.nix | 8 +++++---
 nixos/tests/restic.nix                   | 5 +++++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 8ff8e31864be..fbe6112618c7 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -118,12 +118,13 @@ in
         };
 
         timerConfig = mkOption {
-          type = types.attrsOf unitOption;
+          type = types.nullOr (types.attrsOf unitOption);
           default = {
             OnCalendar = "daily";
           };
           description = ''
             When to run the backup. See man systemd.timer for details.
+            Set to <literal>null</literal> to disable automatically running backup.
           '';
           example = {
             OnCalendar = "00:05";
@@ -282,9 +283,10 @@ in
         })
       ) config.services.restic.backups;
     systemd.timers =
-      mapAttrs' (name: backup: nameValuePair "restic-backups-${name}" {
+      let backupsWithTimer = lib.attrsets.filterAttrs ( name: backup: backup.timerConfig != null ) config.services.restic.backups;
+      in mapAttrs' (name: backup: nameValuePair "restic-backups-${name}" {
         wantedBy = [ "timers.target" ];
         timerConfig = backup.timerConfig;
-      }) config.services.restic.backups;
+      }) backupsWithTimer;
   };
 }
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 16979eab8217..2b0fe1dd2fd8 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -49,6 +49,10 @@ import ./make-test-python.nix (
                     inherit repository passwordFile;
                     pruneOpts = [ "--keep-last 1" ];
                   };
+                  remotenotimer = {
+                    inherit repository passwordFile;
+                    timerConfig = null;
+                  };
                 };
 
                 environment.sessionVariables.RCLONE_CONFIG_LOCAL_TYPE = "local";
@@ -61,6 +65,7 @@ import ./make-test-python.nix (
           server.fail(
               "${pkgs.restic}/bin/restic -r ${repository} -p ${passwordFile} snapshots",
               "${pkgs.restic}/bin/restic -r ${rcloneRepository} -p ${passwordFile} snapshots",
+              "systemctl status restic-backups-remotenotimer.timer",
           )
           server.succeed(
               "mkdir -p /opt",
