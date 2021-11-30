From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zigbee2mqtt: Remove unused argument dataDir
Date: Tue, 30 Nov 2021 06:50:48 +0000
Message-ID: <147985.patch.d633f98987d0@nixpkgs.nixlore.dev>
In-Reply-To: <147985@nixpkgs.nixlore.dev>
References: <147985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147985/commits/d633f98987d02641f8f7a988ddfd7cefb3976887
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/zigbee2mqtt.nix | 9 +--------
 pkgs/servers/zigbee2mqtt/default.nix        | 2 --
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/zigbee2mqtt.nix b/nixos/modules/services/misc/zigbee2mqtt.nix
index b378d9f362fe..3436af066205 100644
--- a/nixos/modules/services/misc/zigbee2mqtt.nix
+++ b/nixos/modules/services/misc/zigbee2mqtt.nix
@@ -22,14 +22,7 @@ in
 
     package = mkOption {
       description = "Zigbee2mqtt package to use";
-      default = pkgs.zigbee2mqtt.override {
-        dataDir = cfg.dataDir;
-      };
-      defaultText = literalExpression ''
-        pkgs.zigbee2mqtt {
-          dataDir = services.zigbee2mqtt.dataDir
-        }
-      '';
+      default = pkgs.zigbee2mqtt;
       type = types.package;
     };
 
diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
index c31edf5c44d1..6f53404823cc 100644
--- a/pkgs/servers/zigbee2mqtt/default.nix
+++ b/pkgs/servers/zigbee2mqtt/default.nix
@@ -4,8 +4,6 @@
 , nixosTests
 , python3
 , nodejs
-  # needed for the NixOS test
-, dataDir ? "/opt/zigbee2mqtt/data"
 }:
 let
   inherit (lib.importJSON ./package.json) name version;
