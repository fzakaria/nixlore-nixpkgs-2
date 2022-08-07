From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/moonraker: update forcedConfig
Date: Sun, 07 Aug 2022 21:19:12 +0000
Message-ID: <185599.patch.07006bf12e0c@nixpkgs.nixlore.dev>
In-Reply-To: <185599@nixpkgs.nixlore.dev>
References: <185599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185599/commits/07006bf12e0c07fbef72960a2bfd21551ee04383
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/moonraker.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 5b4e4bd34dc9..eae468db5a58 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -123,8 +123,12 @@ in {
           host = cfg.address;
           port = cfg.port;
           klippy_uds_address = cfg.klipperSocket;
-          config_path = cfg.configDir;
-          database_path = "${cfg.stateDir}/database";
+          database = {
+            database_path = "${cfg.stateDir}/database";
+          };
+          file_manager = {
+            config_path = cfg.configDir;
+          };
         };
       };
       fullConfig = recursiveUpdate cfg.settings forcedConfig;
