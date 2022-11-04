From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] connman.nix: rename networking.networkmanager to services.networkmanager
Date: Fri, 04 Nov 2022 09:57:41 +0000
Message-ID: <199494.patch.bd7d422401e2@nixpkgs.nixlore.dev>
In-Reply-To: <199494@nixpkgs.nixlore.dev>
References: <199494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199494/commits/bd7d422401e20bd82d363dda5a253abe15c5679a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/connman.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index 498991419579..96241b116a5f 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -98,8 +98,8 @@ in {
     }{
       # TODO: connman seemingly can be used along network manager and
       # connmanFull supports this - so this should be worked out somehow
-      assertion = !config.networking.networkmanager.enable;
-      message = "You can not use services.connman with networking.networkmanager";
+      assertion = !config.services.networkmanager.enable;
+      message = "You can not use services.connman with services.networkmanager";
     }];
 
     environment.systemPackages = [ cfg.package ];
