From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] wpa_supplicant.nix: rename networking.networkmanager to services.networkmanager
Date: Fri, 04 Nov 2022 09:57:45 +0000
Message-ID: <199494.patch.23369dcf44c5@nixpkgs.nixlore.dev>
In-Reply-To: <199494@nixpkgs.nixlore.dev>
References: <199494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199494/commits/23369dcf44c5396ebaa9b66f30fdb323714309d8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wpa_supplicant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 119575bdddb4..3fdce1950b5c 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -488,7 +488,7 @@ in {
       {
         assertion = length cfg.interfaces > 1 -> !cfg.dbusControlled;
         message =
-          let daemon = if config.networking.networkmanager.enable then "NetworkManager" else
+          let daemon = if config.services.networkmanager.enable then "NetworkManager" else
                        if config.services.connman.enable then "connman" else null;
               n = toString (length cfg.interfaces);
           in ''
