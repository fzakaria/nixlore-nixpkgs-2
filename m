From: "CnTeng" <me@snakepi.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dae: use network-online
Date: Thu, 10 Aug 2023 12:26:32 +0000
Message-ID: <248343.patch.24f2116a7a42@nixpkgs.nixlore.dev>
In-Reply-To: <248343@nixpkgs.nixlore.dev>
References: <248343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248343/commits/24f2116a7a4277314642ce0d68fe0873975bc3b5
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dae.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index b0ad2c0d4bb0..231c555b3303 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -20,8 +20,8 @@ in
       unitConfig = {
         Description = "dae Service";
         Documentation = "https://github.com/daeuniverse/dae";
-        After = [ "network.target" "systemd-sysctl.service" ];
-        Wants = [ "network.target" ];
+        After = [ "network-online.target" "systemd-sysctl.service" ];
+        Wants = [ "network-online.target" ];
       };
 
       serviceConfig = {
