From: "ZerataX" <mail@zera.tax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: add pre and post start options
Date: Thu, 10 Jun 2021 13:35:10 +0000
Message-ID: <126479.patch.c8e5b2dc182d@nixpkgs.nixlore.dev>
In-Reply-To: <126479@nixpkgs.nixlore.dev>
References: <126479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126479/commits/c8e5b2dc182dc05f6a1cb1245c76dd578c51c9b4
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 28 +++++++++++++++++++++---
 nixos/tests/restic.nix                   | 11 ++++++++++
 2 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index ac57f271526f..d0214d711990 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -186,6 +186,24 @@ in
           '';
           example = "find /home/matt/git -type d -name .git";
         };
+
+        preStart = mkOption {
+          type = with types; nullOr str;
+          default = null;
+          description = ''
+            A script that runs before a backup is executed.
+          '';
+          example = "program --pause";
+        };
+
+        postStart = mkOption {
+          type = with types; nullOr str;
+          default = null;
+          description = ''
+            A script that runs before after a backup is executed.
+          '';
+          example = "program --continue";
+        };
       };
     }));
     default = {};
@@ -254,8 +272,9 @@ in
           } // optionalAttrs (backup.s3CredentialsFile != null) {
             EnvironmentFile = backup.s3CredentialsFile;
           };
-        } // optionalAttrs (backup.initialize || backup.dynamicFilesFrom != null) {
+        } // optionalAttrs (backup.initialize || backup.preStart != null || backup.dynamicFilesFrom != null) {
           preStart = ''
+            ${builtins.toString backup.preStart}
             ${optionalString (backup.initialize) ''
               ${resticCmd} snapshots || ${resticCmd} init
             ''}
@@ -263,9 +282,12 @@ in
               ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} > ${filesFromTmpFile}
             ''}
           '';
-        } // optionalAttrs (backup.dynamicFilesFrom != null) {
+        } // optionalAttrs (backup.dynamicFilesFrom != null  || backup.postStart != null) {
           postStart = ''
-            rm ${filesFromTmpFile}
+            ${optionalString (backup.dynamicFilesFrom != null) ''
+              rm ${filesFromTmpFile}
+            ''}
+            ${builtins.toString backup.postStart}
           '';
         })
       ) config.services.restic.backups;
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 16979eab8217..70e9a7b92c22 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -49,6 +49,15 @@ import ./make-test-python.nix (
                     inherit repository passwordFile;
                     pruneOpts = [ "--keep-last 1" ];
                   };
+                  pre-post-options-backup = {
+                    inherit repository passwordFile initialize paths pruneOpts;
+                    preStart = ''
+                      echo -n 1 >> /tmp/restic-test
+                    '';
+                    postStart = ''
+                      echo -n 2 >> /tmp/restic-test
+                    '';
+                  };
                 };
 
                 environment.sessionVariables.RCLONE_CONFIG_LOCAL_TYPE = "local";
@@ -90,6 +99,8 @@ import ./make-test-python.nix (
               '${pkgs.restic}/bin/restic -r ${rcloneRepository} -p ${passwordFile} snapshots -c | grep -e "^4 snapshot"',
               "systemctl start restic-backups-remoteprune.service",
               '${pkgs.restic}/bin/restic -r ${repository} -p ${passwordFile} snapshots -c | grep -e "^1 snapshot"',
+              "systemctl start restic-backups-pre-post-options-backup.service",
+              "grep -qE ^12$ /tmp/restic-test"
           )
         '';
       }
