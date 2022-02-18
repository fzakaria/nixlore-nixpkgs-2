From: "Vlastimil Holer" <vlastimil.holer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mysqlBackup: set service Type
Date: Fri, 18 Feb 2022 17:45:33 +0000
Message-ID: <160734.patch.09a6ce91d8fb@nixpkgs.nixlore.dev>
In-Reply-To: <160734@nixpkgs.nixlore.dev>
References: <160734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160734/commits/09a6ce91d8fb488532dbef21fc8da7efba0981d0
X-GitHub-Login: vholer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #158802

Sets the mysql backup systemd service type to "oneshot" to ensure the
service is marked as started after the backup script fully proceeds. This
allows to reliably depend on completing of this service by other services.
---
 nixos/modules/services/backup/mysql-backup.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
index 9fca21002733..c40a0b5abc40 100644
--- a/nixos/modules/services/backup/mysql-backup.nix
+++ b/nixos/modules/services/backup/mysql-backup.nix
@@ -113,9 +113,10 @@ in
         };
       };
       services.mysql-backup = {
-        description = "Mysql backup service";
+        description = "MySQL backup service";
         enable = true;
         serviceConfig = {
+          Type = "oneshot";
           User = cfg.user;
         };
         script = backupScript;
