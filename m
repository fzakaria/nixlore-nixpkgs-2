From: "Tom Dohrmann" <Erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add assertion
Date: Sat, 05 Aug 2023 08:13:06 +0000
Message-ID: <247300.patch.4764706f0ba2@nixpkgs.nixlore.dev>
In-Reply-To: <247300@nixpkgs.nixlore.dev>
References: <247300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247300/commits/4764706f0ba219e7a7ee93bb62069a10478ccc26
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: RaHoni <honisuess@gmail.com>
---
 nixos/modules/services/networking/nebula.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index d464a1aa895a..45279f974ce6 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -259,7 +259,11 @@ in
     # Open the chosen ports for UDP.
     networking.firewall.allowedUDPPorts =
       unique (flatten (mapAttrsToList (netName: netCfg: [netCfg.listen.port] ++ optional (netCfg.serveDns) netCfg.dns.port) enabledNetworks));
-
+assertions =
+      [ { assertion = !(!netcfg.isLighthouse && netcfg.serverDns)
+          message = "serveDns needs isLighthouse to be true";
+        }
+      ];
     # Create the service users and groups.
     users.users = mkMerge (mapAttrsToList (netName: netCfg:
       {
