From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: fix installer profile
Date: Sun, 06 Jun 2021 22:28:23 +0000
Message-ID: <126016.patch.c30b4e2148bf@nixpkgs.nixlore.dev>
In-Reply-To: <126016@nixpkgs.nixlore.dev>
References: <126016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126016/commits/c30b4e2148bf9488889a2d13de36ff8b6741a7b6
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/installation-device.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 8e3aa20daa65..0d5826c68ec5 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -70,7 +70,9 @@ with lib;
     };
 
     # Enable wpa_supplicant, but don't start it by default.
+    networking.usePredictableInterfaceNames = mkDefault false;
     networking.wireless.enable = mkDefault true;
+    networking.wireless.interfaces = mkDefault [ "wlan0" ];
     systemd.services.wpa_supplicant.wantedBy = mkOverride 50 [];
 
     # Tell the Nix evaluator to garbage collect more aggressively.
