From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/borgbackup: specify systemd WorkingDirectory
Date: Sun, 31 Oct 2021 12:48:06 +0000
Message-ID: <143995.patch.62ab77a32251@nixpkgs.nixlore.dev>
In-Reply-To: <143995@nixpkgs.nixlore.dev>
References: <143995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143995/commits/62ab77a322514cfcd24d7cfd41c7e00c9a20f0b8
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 220c571b927e..b2147c1bbfc9 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -152,6 +152,7 @@ let
       serviceConfig = {
         # The service's only task is to ensure that the specified path exists
         Type = "oneshot";
+        WorkingDirectory = cfg.path;
       };
       wantedBy = [ "multi-user.target" ];
     };
