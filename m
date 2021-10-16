From: "Florian Engel" <florianengel39@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/services/backup/borgbackup.nix: Add retry on fail
Date: Sat, 16 Oct 2021 10:02:17 +0000
Message-ID: <141862.patch.0a573c4b6238@nixpkgs.nixlore.dev>
In-Reply-To: <141862@nixpkgs.nixlore.dev>
References: <141862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141862/commits/0a573c4b623861adc9d63e8158c5953dc7740f47
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 22 ++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 5461dbaf0bd0..cbdd30de8885 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -90,6 +90,10 @@ let
           # Borg needs write access to repo if it is not remote
           ++ optional (isLocalPath cfg.repo) cfg.repo;
         PrivateTmp = cfg.privateTmp;
+      } //
+      mkIf cfg.restartOnFail.enable {
+        Restart = "on-failure";
+        RestartSec = cfg.restartOnFail.restartSec;
       };
       environment = {
         BORG_REPO = cfg.repo;
@@ -553,6 +557,24 @@ in {
             example = "--save-space";
           };
 
+          restartOnFail.enable = mkOption {
+            type = types.bool;
+            description = ''
+              Wether borgbackup shall be restarted when it fails
+            '';
+            default = false;
+          };
+
+          restartOnFail.restartSec = mkOption {
+            type = types.str;
+            description = ''
+              Configures the time to sleep before restarting borgbackup . Takes a unit-less value
+              in seconds, or a time span value.
+            '';
+            default = "5min";
+            example = "5min 20s";
+          };
+
         };
       }
     ));
