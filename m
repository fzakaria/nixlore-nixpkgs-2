From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pipewire: install gstreamer plugins
Date: Wed, 23 Dec 2020 20:34:48 +0000
Message-ID: <107489.patch.ee15d557ef00@nixpkgs.nixlore.dev>
In-Reply-To: <107489@nixpkgs.nixlore.dev>
References: <107489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107489/commits/ee15d557ef003c00fd1866b2fffbb22b8ec278f7
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/pipewire.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
index 0ef988d9e69f..a7ddb4d2d3d9 100644
--- a/nixos/modules/services/desktops/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire.nix
@@ -84,6 +84,10 @@ in {
       pulse = {
         enable = mkEnableOption "PulseAudio server emulation";
       };
+
+      gstreamer = {
+        enable = mkEnableOption "GStreamer plugins";
+      };
     };
   };
 
@@ -103,7 +107,10 @@ in {
 
     services.pipewire.sessionManager = mkDefault "${cfg.package}/bin/pipewire-media-session";
 
+    services.pipewire.gstreamer.enable = mkDefault true;
+
     environment.systemPackages = [ cfg.package ]
+                                 ++ lib.optional cfg.gstreamer.enable cfg.package.gstreamer
                                  ++ lib.optional cfg.jack.enable jack-libs;
 
     systemd.packages = [ cfg.package ]
