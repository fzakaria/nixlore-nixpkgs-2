From: =?utf-8?q?Cyryl_P=C5=82otnicki?= <cyplo@cyplo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: add options to control niceness and io scheduling class
Date: Sat, 02 Jul 2022 09:28:43 +0000
Message-ID: <179887.patch.b2ab96d0ff10@nixpkgs.nixlore.dev>
In-Reply-To: <179887@nixpkgs.nixlore.dev>
References: <179887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179887/commits/b2ab96d0ff10d8f823de78548fae8501b33b0193
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 333fdd494e3b..b9f5353adf30 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -222,6 +222,22 @@ in
             A script that must run after finishing the backup process.
           '';
         };
+
+        niceness = mkOption {
+          type = types.ints.between (-20) 19;
+          default = 10;
+          description = ''
+            Backup process niceness.
+          '';
+        };
+
+        ioSchedulingClass = mkOption {
+          type = types.enum [ "idle" "best-effort" "realtime" ];
+          default = "best-effort";
+          description = ''
+            IO scheduling class for the backup process (see ionice(1) for a quick description).
+          '';
+        };
       };
     }));
     default = { };
@@ -296,6 +312,8 @@ in
               RuntimeDirectory = "restic-backups-${name}";
               CacheDirectory = "restic-backups-${name}";
               CacheDirectoryMode = "0700";
+              Nice = backup.niceness;
+              IOSchedulingClass = backup.ioSchedulingClass;
             } // optionalAttrs (backup.environmentFile != null) {
               EnvironmentFile = backup.environmentFile;
             };
