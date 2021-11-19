From: "Jauchi" <tst@p1ng.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/zabbix-agent.nix: added improved documentation for config.services.zabbixAgent.settings
Date: Fri, 19 Nov 2021 19:32:54 +0000
Message-ID: <146661.patch.4b4653c6d25e@nixpkgs.nixlore.dev>
In-Reply-To: <146661@nixpkgs.nixlore.dev>
References: <146661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146661/commits/4b4653c6d25e1e4e1ce5e958bb1d40c3a349bc1b
X-GitHub-Login: Jauchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/zabbix-agent.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/zabbix-agent.nix b/nixos/modules/services/monitoring/zabbix-agent.nix
index c48b973f1ef7..543a8a9e0668 100644
--- a/nixos/modules/services/monitoring/zabbix-agent.nix
+++ b/nixos/modules/services/monitoring/zabbix-agent.nix
@@ -113,6 +113,10 @@ in
         example = {
           Hostname = "example.org";
           DebugLevel = 4;
+          UserParams = [
+            "zfs.get.fsinfo[*],zfs get -o value -Hp $2 $1"
+            "zfs.zpool.health[*],zpool list -H -o health $1"
+          ];
         };
       };
 
