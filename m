From: "xeals" <dev@xeal.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/influxdb2: set timezone data environment variable
Date: Sun, 06 Nov 2022 00:08:17 +0000
Message-ID: <199785.patch.de4601c37ef5@nixpkgs.nixlore.dev>
In-Reply-To: <199785@nixpkgs.nixlore.dev>
References: <199785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199785/commits/de4601c37ef5005ca9ff3553eb9c0804f058ad0e
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go reads the timezone database from ZONEINFO instead of TZDIR, which is otherwise
unset.
---
 nixos/modules/services/databases/influxdb2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
index 92c5a5d7a400..e74de66ddc2f 100644
--- a/nixos/modules/services/databases/influxdb2.nix
+++ b/nixos/modules/services/databases/influxdb2.nix
@@ -40,6 +40,7 @@ in
       after = [ "network.target" ];
       environment = {
         INFLUXD_CONFIG_PATH = configFile;
+        ZONEINFO = "${pkgs.tzdata}/share/zoneinfo";
       };
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/influxd --bolt-path \${STATE_DIRECTORY}/influxd.bolt --engine-path \${STATE_DIRECTORY}/engine";
