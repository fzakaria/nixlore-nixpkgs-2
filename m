From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] Removed package option from module and rec from package
Date: Fri, 30 Jul 2021 15:25:56 +0000
Message-ID: <132082.patch.30155eec1b75@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/30155eec1b75366b069dc5517456f0931c483521
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 15 +++++----------
 pkgs/tools/networking/nordvpn/default.nix     |  6 ++++--
 2 files changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 9495efa7c99f..e0e410c46c9f 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -4,16 +4,11 @@ with lib;
 
 let
   cfg = config.services.nordvpn;
+  package = pkgs.nordvpn;
 in {
   options = {
     services.nordvpn = {
       enable = mkEnableOption "nordvpn";
-
-      package = mkOption {
-        description = "NordVPN Package";
-        type = types.package;
-        default = pkgs.nordvpn;
-      };
     };
   };
 
@@ -23,7 +18,7 @@ in {
 
     users.groups.nordvpn = {};
 
-    systemd.packages = [ cfg.package ];
+    systemd.packages = [ package ];
 
     systemd.sockets.nordvpnd.wantedBy = [ "sockets.target" ];
 
@@ -38,16 +33,16 @@ in {
       # NOTE: the preStart process is needed to provide RSA key and server list for the nordvpn daemon
       # NOTE: and the openvpn copying is due to the openvpn that come with the package is using /sbin/ip which doesn't exist in nixos
       preStart = ''
-        cp -r ${cfg.package}/var/lib/nordvpn/* /var/lib/nordvpn/
+        cp -r ${package}/var/lib/nordvpn/* /var/lib/nordvpn/
         cp ${pkgs.openvpn}/bin/openvpn /var/lib/nordvpn/openvpn
       '';
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/nordvpnd";
+        ExecStart = "${package}/bin/nordvpnd";
         StateDirectory = "nordvpn";
       };
     };
 
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [ package ];
   };
 }
diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
index 38c8a01a9099..d33703acf908 100644
--- a/pkgs/tools/networking/nordvpn/default.nix
+++ b/pkgs/tools/networking/nordvpn/default.nix
@@ -1,8 +1,10 @@
 { stdenv, lib, fetchurl, libxml2, autoPatchelfHook, dpkg }:
 
-stdenv.mkDerivation rec {
-  name = "nordvpn";
+let
   version = "3.10.0-1";
+in stdenv.mkDerivation {
+  pname = "nordvpn";
+  inherit version;
 
   src = fetchurl {
     url = "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_${version}_amd64.deb";
