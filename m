From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-device: replace wpa_supplicant by iwd
Date: Tue, 01 Dec 2020 09:20:39 +0000
Message-ID: <105561.patch.f36ef8f4618f@nixpkgs.nixlore.dev>
In-Reply-To: <105561@nixpkgs.nixlore.dev>
References: <105561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105561/commits/f36ef8f4618fa4b441b9f3bfac95862f2c69c994
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/installation-cd-graphical-base.nix     | 2 ++
 nixos/modules/profiles/installation-device.nix              | 6 ++----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 4a00c52916f6..e32121f21af6 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -27,6 +27,8 @@ with lib;
   # Provide networkmanager for easy wireless configuration.
   networking.networkmanager.enable = true;
   networking.wireless.enable = mkImageMediaOverride false;
+  # Using networkmanager with iwd is still buggy at the moment
+  networking.wireless.iwd.enable = false;
 
   # KDE complains if power management is disabled (to be precise, if
   # there is no power management backend such as upower).
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index ae9be08c8d85..be6ec2c6485f 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -74,10 +74,8 @@ with lib;
       permitRootLogin = "yes";
     };
 
-    # Enable wpa_supplicant, but don't start it by default.
-    networking.wireless.enable = mkDefault true;
-    networking.wireless.userControlled.enable = true;
-    systemd.services.wpa_supplicant.wantedBy = mkOverride 50 [];
+    # Enable iwd by default for wireless networking
+    networking.wireless.iwd.enable = mkDefault true;
 
     # Tell the Nix evaluator to garbage collect more aggressively.
     # This is desirable in memory-constrained environments that don't
