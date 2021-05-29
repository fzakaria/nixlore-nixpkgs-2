From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] quartus: formatting fixes from review
Date: Sat, 29 May 2021 22:20:56 +0000
Message-ID: <124906.patch.778c776ab6b9@nixpkgs.nixlore.dev>
In-Reply-To: <124906@nixpkgs.nixlore.dev>
References: <124906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124906/commits/778c776ab6b96d2c8031790bf8d6755bb4f3aea1
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/quartus-prime/default.nix |  7 ++++---
 pkgs/applications/editors/quartus-prime/quartus.nix | 13 +++++++------
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index 05cc97d86679..773b1f278e0f 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, lib, buildFHSUserEnv, callPackage, makeDesktopItem, writeScript,
-  supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ] ,
-  unwrapped ? callPackage ./quartus.nix { inherit supportedDevices; } }:
+{ stdenv, lib, buildFHSUserEnv, callPackage, makeDesktopItem, writeScript
+, supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ]
+, unwrapped ? callPackage ./quartus.nix { inherit supportedDevices; }
+}:
 
 let
   desktopItem = makeDesktopItem {
diff --git a/pkgs/applications/editors/quartus-prime/quartus.nix b/pkgs/applications/editors/quartus-prime/quartus.nix
index 1ec862d666f6..9475f4417031 100644
--- a/pkgs/applications/editors/quartus-prime/quartus.nix
+++ b/pkgs/applications/editors/quartus-prime/quartus.nix
@@ -1,5 +1,6 @@
-{ stdenv, lib, unstick, requireFile,
-  supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ] }:
+{ stdenv, lib, unstick, requireFile
+, supportedDevices ? [ "Arria II" "Cyclone V" "Cyclone IV" "Cyclone 10 LP" "MAX II/V" "MAX 10 FPGA" ]
+}:
 
 let
   deviceIds = {
@@ -85,12 +86,12 @@ in stdenv.mkDerivation rec {
       rm -r $out/uninstall $out/logs
     '';
 
-  meta = {
+  meta = with lib; {
     inherit homepage;
     description = "FPGA design and simulation software";
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
+    license = licenses.unfree;
+    platforms = platforms.linux;
     hydraPlatforms = [ ]; # requireFile srcs cannot be fetched by hydra, ignore
-    maintainers = with lib.maintainers; [ kwohlfahrt ];
+    maintainers = with maintainers; [ kwohlfahrt ];
   };
 }
