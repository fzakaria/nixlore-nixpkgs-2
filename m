From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: add repositoryFile option
Date: Tue, 22 Dec 2020 13:46:10 +0000
Message-ID: <107404.patch.f6303c0e90e4@nixpkgs.nixlore.dev>
In-Reply-To: <107404@nixpkgs.nixlore.dev>
References: <107404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107404/commits/f6303c0e90e463ac770a25c6c8400180a4978334
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows backups to a restic Rest Server repository without storing
the credentials in the nix store.
---
 nixos/modules/services/backup/restic.nix | 30 +++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 573f0efa9da4..56fa02e271a3 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -85,13 +85,23 @@ in
         };
 
         repository = mkOption {
-          type = types.str;
+          type = types.nullOr types.str;
+          default = null;
           description = ''
             repository to backup to.
           '';
           example = "sftp:backup@192.168.1.100:/backups/${name}";
         };
 
+        repositoryFile = mkOption {
+          type = types.nullOr (types.either types.str types.path);
+          default = null;
+          description = ''
+            file including repository to backup to.
+          '';
+          example = "/etc/nixos/restic-repository";
+        };
+
         paths = mkOption {
           type = types.listOf types.str;
           default = [];
@@ -210,6 +220,21 @@ in
   };
 
   config = {
+    assertions = [
+      {
+        assertion = builtins.all
+          (backup: (backup.repository == null || backup.repositoryFile == null))
+          (builtins.attrValues config.services.restic.backups);
+        message = "`services.restic.backups.<name>.repository` and `services.restic.backups.<name>.repositoryFile` are mutually exclusive";
+      }
+      {
+        assertion = builtins.all
+          (backup: (backup.repository != null || backup.repositoryFile != null))
+          (builtins.attrValues config.services.restic.backups);
+        message = "Either `services.restic.backups.<name>.repository` or `services.restic.backups.<name>.repositoryFile` has to be defined";
+      }
+    ];
+
     systemd.services =
       mapAttrs' (name: backup:
         let
@@ -231,7 +256,10 @@ in
         in nameValuePair "restic-backups-${name}" ({
           environment = {
             RESTIC_PASSWORD_FILE = backup.passwordFile;
+          } // optionalAttrs (backup.repository != null) {
             RESTIC_REPOSITORY = backup.repository;
+          } // optionalAttrs (backup.repositoryFile != null) {
+            RESTIC_REPOSITORY_FILE = backup.repositoryFile;
           } // optionalAttrs (backup.rcloneOptions != null) (mapAttrs' (name: value:
             nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
           ) backup.rcloneOptions) // optionalAttrs (backup.rcloneConfigFile != null) {
