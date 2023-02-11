From: "Alex Vanderpot" <alex@vanderpot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix syntax
Date: Sat, 11 Feb 2023 06:03:05 +0000
Message-ID: <215773.patch.0ce94e83f952@nixpkgs.nixlore.dev>
In-Reply-To: <215773@nixpkgs.nixlore.dev>
References: <215773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215773/commits/0ce94e83f952eac9417ad13304252bba7916daa1
X-GitHub-Login: ajvpot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 39a96e4b0791..2d4fc9c2d1ca 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -479,8 +479,10 @@ in {
       wantedBy = [ "network-online.target" ];
     };
 
-    systemd.services.ModemManager.aliases = [ "dbus-org.freedesktop.ModemManager1.service" ];
-    systemd.services.ModemManager.path = [ pkgs.libqmi ] // optionalAttrs cfg.enableFccUnlock;
+    systemd.services.ModemManager = {
+      aliases = [ "dbus-org.freedesktop.ModemManager1.service" ];
+      path = if cfg.enableFccUnlock then [ pkgs.libqmi ] else [];
+    };
 
     systemd.services.NetworkManager-dispatcher = {
       wantedBy = [ "network.target" ];
