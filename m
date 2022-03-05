From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modemmanager: add modemManagerFlags option
Date: Sat, 05 Mar 2022 13:54:22 +0000
Message-ID: <162894.patch.8d89b038ec54@nixpkgs.nixlore.dev>
In-Reply-To: <162894@nixpkgs.nixlore.dev>
References: <162894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162894/commits/8d89b038ec54d6faccaf112d42c15c3afa8a7ffe
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/networkmanager.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 7a9d9e5428a7..eecfccf296af 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -395,6 +395,12 @@ in {
           for more details.
         '';
       };
+
+      modemManagerFlags = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = "Flags to be passed to the ModemManager daemon.";
+      };
     };
   };
 
@@ -517,7 +523,13 @@ in {
       wantedBy = [ "network-online.target" ];
     };
 
-    systemd.services.ModemManager.aliases = [ "dbus-org.freedesktop.ModemManager1.service" ];
+    systemd.services.ModemManager = {
+      serviceConfig.ExecStart = [
+        "" # clear ExecStart from upstream unit file.
+        "${pkgs.modemmanager}/sbin/ModemManager ${toString cfg.modemManagerFlags}"
+      ];
+      aliases = [ "dbus-org.freedesktop.ModemManager1.service" ];
+    };
 
     systemd.services.NetworkManager-dispatcher = {
       wantedBy = [ "network.target" ];
