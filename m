From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/openvpn: added restartAfterSleep option Additional systemd unit that hooks to sleep.target and kills openvpn processes
Date: Sun, 04 Dec 2022 02:11:30 +0000
Message-ID: <204390.patch.3d17d6fff637@nixpkgs.nixlore.dev>
In-Reply-To: <204390@nixpkgs.nixlore.dev>
References: <204390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204390/commits/3d17d6fff637cfadd6adb10adaf58bd8451fb90e
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index 492a0936fdbb..3a255b9172cc 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -70,6 +70,16 @@ let
       serviceConfig.Type = "notify";
     };
 
+  restartService = optionalAttrs cfg.restartAfterSleep {
+      openvpn-restart = {
+          wantedBy = [ "sleep.target" ];
+          path = [ pkgs.procps ];
+          script = "pkill --signal SIGHUP --exact openvpn";
+          #SIGHUP makes openvpn process to self-exit and then it got restarted by systemd because of Restart=always
+          description = "Sends a signal to OpenVPN process to trigger a restart after return from sleep";
+        };
+    };
+
 in
 
 {
@@ -201,6 +211,12 @@ in
 
     };
 
+  services.openvpn.restartAfterSleep = mkOption {
+    default = true;
+    type = types.bool;
+    description = lib.mdDoc "Whether OpenVPN clients should be restarted after sleep.";
+    };
+
   };
 
 
@@ -208,7 +224,8 @@ in
 
   config = mkIf (cfg.servers != {}) {
 
-    systemd.services = listToAttrs (mapAttrsFlatten (name: value: nameValuePair "openvpn-${name}" (makeOpenVPNJob value name)) cfg.servers);
+    systemd.services = (listToAttrs (mapAttrsFlatten (name: value: nameValuePair "openvpn-${name}" (makeOpenVPNJob value name)) cfg.servers))
+     // restartService;
 
     environment.systemPackages = [ openvpn ];
 
