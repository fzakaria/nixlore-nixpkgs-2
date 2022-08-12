From: =?utf-8?q?Janne_He=C3=9F?= <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixos/tautulli: add option to open firewall"
Date: Fri, 12 Aug 2022 15:24:31 +0000
Message-ID: <186303.patch.41f0eea1b74f@nixpkgs.nixlore.dev>
In-Reply-To: <186303@nixpkgs.nixlore.dev>
References: <186303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186303/commits/41f0eea1b74f3934d6762c04668b652ae2d4abc2
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c1c3328fe2d38065ada9622ea54d43e6a70ec457.
---
 nixos/modules/services/misc/tautulli.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/misc/tautulli.nix b/nixos/modules/services/misc/tautulli.nix
index 3de24a24dac1..9a972b291225 100644
--- a/nixos/modules/services/misc/tautulli.nix
+++ b/nixos/modules/services/misc/tautulli.nix
@@ -32,12 +32,6 @@ in
         description = "TCP port where Tautulli listens.";
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Open ports in the firewall for Tautulli.";
-      };
-
       user = mkOption {
         type = types.str;
         default = "plexpy";
@@ -80,8 +74,6 @@ in
       };
     };
 
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
-
     users.users = mkIf (cfg.user == "plexpy") {
       plexpy = { group = cfg.group; uid = config.ids.uids.plexpy; };
     };
