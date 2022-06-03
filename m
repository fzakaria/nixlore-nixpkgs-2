From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/asf: restart when self restarting
Date: Fri, 03 Jun 2022 16:30:11 +0000
Message-ID: <176133.patch.d8cd684b6205@nixpkgs.nixlore.dev>
In-Reply-To: <176133@nixpkgs.nixlore.dev>
References: <176133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176133/commits/d8cd684b62053cb373c1ada9d41434fe737e6177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/asf.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
index 3d876ec712fc..4eb24b704c7f 100644
--- a/nixos/modules/services/games/asf.nix
+++ b/nixos/modules/services/games/asf.nix
@@ -183,6 +183,7 @@ in
             WorkingDirectory = cfg.dataDir;
             Type = "simple";
             ExecStart = "${cfg.package}/bin/ArchiSteamFarm --path ${cfg.dataDir} --process-required --no-restart --service --no-config-migrate";
+            Restart = "always";
 
             # mostly copied from the default systemd service
             PrivateTmp = true;
