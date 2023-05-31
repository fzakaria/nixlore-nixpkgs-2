From: "BobTheBob9" <for.oliver.kirkham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] add local game transfers option to programs.steam module
Date: Wed, 31 May 2023 21:44:57 +0000
Message-ID: <235274.patch.391a69ed4277@nixpkgs.nixlore.dev>
In-Reply-To: <235274@nixpkgs.nixlore.dev>
References: <235274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235274/commits/391a69ed4277d59ec4fa4912308a6c30c940aca4
X-GitHub-Login: BobTheBob9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index c63b31bde11f..410a3223926b 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -82,6 +82,14 @@ in {
       '';
     };
 
+    localNetworkGameTransfers.openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mcDoc ''
+        Open ports for Steam Local Network Game Transfers.
+      '';
+    };
+
     gamescopeSession = mkOption {
       description = mdDoc "Run a GameScope driven Steam session from your display-manager";
       default = {};
@@ -148,6 +156,10 @@ in {
         allowedTCPPorts = [ 27015 ]; # SRCDS Rcon port
         allowedUDPPorts = [ 27015 ]; # Gameplay traffic
       })
+
+      mkIf cfg.localNetworkGameTransfers.openFirewall {
+        allowedTCPPorts = [ 24070 ]; # Local game transfers require port 24070 open, as shown here https://help.steampowered.com/en/faqs/view/46BD-6BA8-B012-CE43
+      })
     ];
   };
 
