From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] Updated nordvpn module and package
Date: Fri, 30 Jul 2021 15:25:54 +0000
Message-ID: <132082.patch.965ca7dc63b1@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/965ca7dc63b16dd449e07b9f44c1731201319ec5
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 44 ++++---------------
 pkgs/tools/networking/nordvpn/default.nix     | 11 +++--
 2 files changed, 16 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 765b8612772d..9495efa7c99f 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -19,38 +19,24 @@ in {
 
   config = mkIf cfg.enable {
     boot.kernelModules = [ "tun" ];
-
     networking.iproute2.enable = true;
 
     users.groups.nordvpn = {};
 
-    systemd.sockets.nordvpnd = {
-      description = "NordVPN Daemon Socket";
-      partOf = [ "nordvpnd.service" ];
-      listenStreams = [ "/run/nordvpn/nordvpnd.sock" ];
-      wantedBy = [ "sockets.target" ];
+    systemd.packages = [ cfg.package ];
 
-      socketConfig = {
-        NoDelay = "true";
-        SocketGroup = "nordvpn";
-        SocketMode = "0770";
-      };
-    };
+    systemd.sockets.nordvpnd.wantedBy = [ "sockets.target" ];
 
     systemd.services.nordvpnd = {
-      description = "NordVPN Daemon";
-      requires = [ "nordvpnd.socket" ];
-      after = [ "network-online.target" ];
-      wants = [ "network-online.target" ];
-
       wantedBy = ["default.target"];
-
-      path = [
-        pkgs.iptables
-        pkgs.iproute2
-        pkgs.sysctl
+      path = with pkgs; [
+        iptables
+        iproute2
+        sysctl
       ];
 
+      # NOTE: the preStart process is needed to provide RSA key and server list for the nordvpn daemon
+      # NOTE: and the openvpn copying is due to the openvpn that come with the package is using /sbin/ip which doesn't exist in nixos
       preStart = ''
         cp -r ${cfg.package}/var/lib/nordvpn/* /var/lib/nordvpn/
         cp ${pkgs.openvpn}/bin/openvpn /var/lib/nordvpn/openvpn
@@ -58,22 +44,10 @@ in {
 
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/nordvpnd";
-        NonBlocking = "true";
-        KillMode = "process";
-        Restart = "on-failure";
-        RestartSec = "5";
-        Group = "nordvpn";
+        StateDirectory = "nordvpn";
       };
     };
 
-    systemd.tmpfiles.rules = mkAfter [
-      "d /run/nordvpn 0770 root nordvpn"
-      # Maybe there is a better way to address this?
-      "d /var/lib/nordvpn/ 0770 root nordvpn"
-    ];
-
-    nixpkgs.config.allowUnfree = true;
-
     environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
index 60c5cf53af69..b567f6979d64 100644
--- a/pkgs/tools/networking/nordvpn/default.nix
+++ b/pkgs/tools/networking/nordvpn/default.nix
@@ -16,10 +16,13 @@ stdenv.mkDerivation rec {
   unpackPhase = "dpkg -x $src unpacked";
 
   installPhase = ''
-      mkdir -p $out/bin
-      cp -r unpacked/* $out/
-      cp $out/usr/bin/* $out/bin
-      cp $out/usr/sbin/* $out/bin
+    mkdir -p $out/
+
+    sed -i 's;ExecStart=.*;;g' unpacked/usr/lib/systemd/system/nordvpnd.service
+    
+    cp -r unpacked/* $out/
+    mv $out/usr/* $out/
+    cp $out/sbin/* $out/bin/
   '';
 
   meta = with lib; {
