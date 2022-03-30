From: =?utf-8?q?Andreas_St=C3=BChrk?= <andy@hammerhartes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireplumber: Fix configuration file syntax
Date: Wed, 30 Mar 2022 22:14:08 +0000
Message-ID: <166491.patch.89e15d33f39f@nixpkgs.nixlore.dev>
In-Reply-To: <166491@nixpkgs.nixlore.dev>
References: <166491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166491/commits/89e15d33f39fa6bc97d31e896b8c1c961f37de37
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/pipewire/wireplumber.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
index 32206ccb4e60..1dbdd842c4a1 100644
--- a/nixos/modules/services/desktops/pipewire/wireplumber.nix
+++ b/nixos/modules/services/desktops/pipewire/wireplumber.nix
@@ -38,7 +38,7 @@ in
 
     environment.etc."wireplumber/main.lua.d/80-nixos.lua" = lib.mkIf (!pwUsedForAudio) {
      text = ''
-        # Pipewire is not used for audio, so prevent it from grabbing audio devices
+        -- Pipewire is not used for audio, so prevent it from grabbing audio devices
         alsa_monitor.enable = function() end
       '';
     };
