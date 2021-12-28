From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireless: disable SAE by default
Date: Tue, 28 Dec 2021 11:01:41 +0000
Message-ID: <152443.patch.449f8c5bbad5@nixpkgs.nixlore.dev>
In-Reply-To: <152443@nixpkgs.nixlore.dev>
References: <152443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152443/commits/449f8c5bbad5b7acd2a3304566e59e7c32d6e6c5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this is not working as expected and results in
authentication failures in some cases. See issue #151729.
---
 nixos/modules/services/networking/wpa_supplicant.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 07dec8ea7181..73e356d4c42a 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -254,10 +254,10 @@ in {
 
             authProtocols = mkOption {
               default = [
-                # WPA2 and WPA3
-                "WPA-PSK" "WPA-EAP" "SAE"
+                # WPA2
+                "WPA-PSK" "WPA-EAP"
                 # 802.11r variants of the above
-                "FT-PSK" "FT-EAP" "FT-SAE"
+                "FT-PSK" "FT-EAP"
               ];
               # The list can be obtained by running this command
               # awk '
