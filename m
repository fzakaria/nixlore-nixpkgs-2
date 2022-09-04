From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/vaultwarden: fix race with backup
Date: Sun, 04 Sep 2022 17:05:04 +0000
Message-ID: <189744.patch.7160e94e2709@nixpkgs.nixlore.dev>
In-Reply-To: <189744@nixpkgs.nixlore.dev>
References: <189744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189744/commits/7160e94e270984312e93719b03f268cc1a393af9
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when vaultwarden starts while backup-vaultwarden.service is running, it
fails because the sqlite database is locked
---
 nixos/modules/services/security/vaultwarden/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index f33ed300baf5..dd9390f4ede6 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -210,6 +210,8 @@ ADMIN_TOKEN=...copy-paste a unique generated secret token here...
         BACKUP_FOLDER = cfg.backupDir;
       };
       path = with pkgs; [ sqlite ];
+      # if both services are started at the same time, vaultwarden fails with "database is locked"
+      before = [ "vaultwarden.service" ];
       serviceConfig = {
         SyslogIdentifier = "backup-vaultwarden";
         Type = "oneshot";
