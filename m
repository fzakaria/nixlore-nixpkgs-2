From: "daroche" <him@daroche.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minecraft-server: slightly loosen systemd unit hardening
Date: Sun, 13 Dec 2026 10:45:58 +0000
Message-ID: <601792.patch.c078408df1de@nixpkgs.nixlore.dev>
In-Reply-To: <601792@nixpkgs.nixlore.dev>
References: <601792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601792/commits/c078408df1deb594645937de25c6bdb121fd3516
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/minecraft-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index 9b01d1f25bf2..4a2e18c76b77 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -261,12 +261,12 @@ in
         SystemCallArchitectures = "native";
         SystemCallFilter = [
           "@system-service"
-          "~@chown"
           "~@keyring"
           "~@resources"
           "~@setuid"
           "~@privileged"
         ];
+        SystemCallErrorNumber = "EPERM";
         UMask = "0077";
       };
 
