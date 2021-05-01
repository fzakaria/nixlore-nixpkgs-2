From: "Tyler Slabinski" <tslabinski@hyannisportresearch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos/plasma5: Add mobile.enable option for plasma
Date: Sat, 01 May 2021 01:47:04 +0000
Message-ID: <121345.patch.da6a39436b20@nixpkgs.nixlore.dev>
In-Reply-To: <121345@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345/commits/da6a39436b20d9aecbb32b863ac8a97a2e8f4941
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/desktop-managers/plasma5.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 9191a54e2b1b..97dac3d32505 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -205,6 +205,14 @@ in
       default = {};
       type = kdeConfigurationType;
     };
+
+    mobile.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable support for running the Plasma Mobile shell.
+      '';
+    };
   };
 
   imports = [
@@ -365,6 +373,9 @@ in
         ++ lib.optional (cfg.phononBackend == "gstreamer") libsForQt5.phonon-backend-gstreamer
         ++ lib.optional (cfg.phononBackend == "vlc") libsForQt5.phonon-backend-vlc
 
+        # Plasma mobile
+        ++ lib.optional cfg.mobile.enable plasma-phone-components
+
         # Optional hardware support features
         ++ lib.optionals config.hardware.bluetooth.enable [ bluedevil bluez-qt pkgs.openobex pkgs.obexftp ]
         ++ lib.optional config.networking.networkmanager.enable plasma-nm
