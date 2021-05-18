From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartus-prime-lite: Add postInstall option
Date: Tue, 18 May 2021 08:44:40 +0000
Message-ID: <123469.patch.3c4c1b9b457a@nixpkgs.nixlore.dev>
In-Reply-To: <123469@nixpkgs.nixlore.dev>
References: <123469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123469/commits/3c4c1b9b457a2dbd04aa31eb09fae0b798833d7c
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to remove unused files to reduce closure size.

For example, if you're only going to use the twentynm platform:

    quartus-prime-lite.override {
      postInstall = ''
        find $out/modelsim_ase/altera/{verilog,vhdl}/* ! -name src ! -path '*twentynm*' -delete
      '';
    }
---
 pkgs/applications/editors/quartus-prime/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index 96a543f3cb58..8a86059a64a5 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -1,5 +1,7 @@
-{ buildFHSUserEnv, makeDesktopItem, writeScript, stdenv, lib, requireFile, unstick,
-  supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ] }:
+{ buildFHSUserEnv, makeDesktopItem, writeScript, stdenv, lib, requireFile, unstick
+, supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ]
+, postInstall ? ""
+}:
 
 let
   deviceIds = {
@@ -82,6 +84,8 @@ let
         --mode unattended --installdir $out --accept_eula 1
 
       rm -r $out/uninstall $out/logs
+
+      ${postInstall}
     '';
 
     meta = {
