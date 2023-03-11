From: "Luis Chavarriaga" <luischa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] address code review
Date: Sat, 11 Mar 2023 06:50:21 +0000
Message-ID: <220616.patch.daaec93c08fd@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616/commits/daaec93c08fd98a0dbc5a8cec49ee07f3f69fc60
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 21 +++++++------------
 .../networking/nordvpn/default.nix            | 17 ++++++++-------
 2 files changed, 17 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 67062086be94..6820ab5d10c5 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -15,12 +15,19 @@ with lib; {
   config = mkIf config.services.nordvpn.enable {
     environment.systemPackages = [ pkgs.nordvpn ];
 
-    users.groups.nordvpn = {};
+    users.groups.nordvpn = { };
     systemd = {
       services.nordvpn = {
         description = "NordVPN daemon.";
         serviceConfig = {
           ExecStart = "${pkgs.nordvpn}/bin/nordvpnd";
+          ExecStartPre = ''
+            ${pkgs.bash}/bin/bash -c '\
+              mkdir -m 700 -p /var/lib/nordvpn; \
+              if [ -z "$(ls -A /var/lib/nordvpn)" ]; then \
+                cp -r ${pkgs.nordvpn}/var/lib/nordvpn/* /var/lib/nordvpn; \
+              fi'
+          '';
           NonBlocking = true;
           KillMode = "process";
           Restart = "on-failure";
@@ -33,18 +40,6 @@ with lib; {
         after = [ "network-online.target" ];
         wants = [ "network-online.target" ];
       };
-
-      tmpfiles.rules = [
-        "d /run/nordvpn 0770 root nordvpn"
-      ];
     };
-
-    system.activationScripts.nordvpn = ''
-      mkdir -p /run/nordvpn
-      mkdir -m 700 -p /var/lib/nordvpn
-      if [ -z "$(ls -A /var/lib/nordvpn)" ]; then
-        cp -r ${pkgs.nordvpn}/var/lib/nordvpn/* /var/lib/nordvpn
-      fi
-    '';
   };
 }
diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
index a59965b92923..5d64e643b328 100644
--- a/pkgs/applications/networking/nordvpn/default.nix
+++ b/pkgs/applications/networking/nordvpn/default.nix
@@ -1,9 +1,9 @@
-{ autoPatchelfHook, buildFHSUserEnv, dpkg, fetchurl, lib, stdenv, sysctl
+{ autoPatchelfHook, buildFHSEnvChroot, dpkg, fetchurl, lib, stdenv, sysctl
 , iptables, iproute2, procps, cacert, libxml2, libidn2, zlib, wireguard-tools }:
 
 let
   pname = "nordvpn";
-  version = "3.15.5";
+  version = "3.16.2";
 
   nordVPNBase = stdenv.mkDerivation {
     inherit pname version;
@@ -11,7 +11,7 @@ let
     src = fetchurl {
       url =
         "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_${version}_amd64.deb";
-      hash = "sha256-7IvtpWiwVFaOc9/2NzG9mAGaWAeBZXNPdqCumdslawI=";
+      hash = "sha256-6aAslJ2xwj+khF6HOMtkF0iclrUzhBV64xrHgs5Nc2s=";
     };
 
     buildInputs = [ libxml2 libidn2 ];
@@ -22,20 +22,21 @@ let
 
     unpackPhase = ''
       runHook preUnpack
-      dpkg --fsys-tarfile $src | tar --extract
+      dpkg --extract $src .
       runHook postUnpack
     '';
 
     installPhase = ''
       runHook preInstall
-      mv usr/ $out/
+      mkdir -p $out
+      mv usr/* $out/
       mv var/ $out/
       mv etc/ $out/
       runHook postInstall
     '';
   };
 
-  nordVPNfhs = buildFHSUserEnv {
+  nordVPNfhs = buildFHSEnvChroot {
     name = "nordvpnd";
     runScript = "nordvpnd";
 
@@ -64,10 +65,10 @@ in stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin $out/share $out/lib/systemd/system
+    mkdir -p $out/bin $out/share
     ln -s ${nordVPNBase}/bin/nordvpn $out/bin
     ln -s ${nordVPNfhs}/bin/nordvpnd $out/bin
-    ln -s ${nordVPNBase}/share/{bash-completion,doc,man} $out/share/
+    ln -s ${nordVPNBase}/share/* $out/share/
     ln -s ${nordVPNBase}/var $out/
     runHook postInstall
   '';
