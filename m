From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkmanager: make VPN bloat optional
Date: Sun, 24 Apr 2022 16:46:54 +0000
Message-ID: <170109.patch.ed2a08e82dbd@nixpkgs.nixlore.dev>
In-Reply-To: <170109@nixpkgs.nixlore.dev>
References: <170109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170109/commits/ed2a08e82dbd8b66d2267895d0eff4db84f386e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These plugins depend on Gnome and Javascript.
---
 .../services/networking/networkmanager.nix    | 51 +++++++++++--------
 1 file changed, 30 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 242afd548df3..7fbd26abbd02 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -385,6 +385,16 @@ in {
         '';
       };
 
+      enablePlugins =  mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Enable some VPN plugins.
+          Disable this if you do not configure VPNs with
+          networkmanager and wish to reduce bloat.
+        '';
+      };
+
       enableStrongSwan = mkOption {
         type = types.bool;
         default = false;
@@ -465,12 +475,7 @@ in {
 
     environment.systemPackages = packages;
 
-    users.groups = {
-      networkmanager.gid = config.ids.gids.networkmanager;
-      nm-openvpn.gid = config.ids.gids.nm-openvpn;
-    };
-
-    users.users = {
+    users.users = mkIf cfg.enablePlugins {
       nm-openvpn = {
         uid = config.ids.uids.nm-openvpn;
         group = "nm-openvpn";
@@ -482,15 +487,21 @@ in {
       };
     };
 
+    users.groups = {
+      networkmanager.gid = config.ids.gids.networkmanager;
+    } // (mkIf cfg.enablePlugins {
+      nm-openvpn.gid = config.ids.gids.nm-openvpn;
+    });
+
     systemd.packages = packages;
 
     systemd.tmpfiles.rules = [
       "d /etc/NetworkManager/system-connections 0700 root root -"
       "d /etc/ipsec.d 0700 root root -"
-      "d /var/lib/NetworkManager-fortisslvpn 0700 root root -"
 
       "d /var/lib/misc 0755 root root -" # for dnsmasq.leases
-    ];
+    ] ++ lib.optional cfg.enablePlugins
+      "d /var/lib/NetworkManager-fortisslvpn 0700 root root -";
 
     systemd.services.NetworkManager = {
       wantedBy = [ "network.target" ];
@@ -526,21 +537,19 @@ in {
       })
 
       {
-        networkmanager.plugins = with pkgs; [
-          networkmanager-fortisslvpn
-          networkmanager-iodine
-          networkmanager-l2tp
-          networkmanager-openconnect
-          networkmanager-openvpn
-          networkmanager-vpnc
-          networkmanager-sstp
-        ];
+        networkmanager.plugins = with pkgs;
+          lib.optionals cfg.enablePlugins [
+            networkmanager-openconnect
+            networkmanager-fortisslvpn
+            networkmanager-iodine
+            networkmanager-l2tp
+            networkmanager-openvpn
+            networkmanager-sstp
+            networkmanager-vpnc
+          ] ++ lib.optional cfg.enableStrongSwan
+            networkmanager_strongswan;
       }
 
-      (mkIf cfg.enableStrongSwan {
-        networkmanager.plugins = [ pkgs.networkmanager_strongswan ];
-      })
-
       (mkIf enableIwd {
         wireless.iwd.enable = true;
       })
