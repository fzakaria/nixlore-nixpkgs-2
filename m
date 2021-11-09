From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/influxdb: restart on failure
Date: Tue, 09 Nov 2021 20:30:59 +0000
Message-ID: <145246.patch.dd18556a10cd@nixpkgs.nixlore.dev>
In-Reply-To: <145246@nixpkgs.nixlore.dev>
References: <145246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145246/commits/dd18556a10cdb0e0b5cf5c54e6323b6d5d08468b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/influxdb.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
index f7383b2023a4..718c2e6c84f1 100644
--- a/nixos/modules/services/databases/influxdb.nix
+++ b/nixos/modules/services/databases/influxdb.nix
@@ -166,6 +166,7 @@ in
       after = [ "network.target" ];
       serviceConfig = {
         ExecStart = ''${cfg.package}/bin/influxd -config "${configFile}"'';
+        Restart = "on-failure";
         User = cfg.user;
         Group = cfg.group;
       };
