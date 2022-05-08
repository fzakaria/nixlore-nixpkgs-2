From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] seabios: add csm and tsc options
Date: Sun, 08 May 2022 13:33:56 +0000
Message-ID: <172059.patch.893e88918222@nixpkgs.nixlore.dev>
In-Reply-To: <172059@nixpkgs.nixlore.dev>
References: <172059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172059/commits/893e88918222a1aeb550312c17bf191718f7d731
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/seabios/default.nix         | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/virtualization/seabios/default.nix b/pkgs/applications/virtualization/seabios/default.nix
index c6442b57a421..23c3ce3dbd7c 100644
--- a/pkgs/applications/virtualization/seabios/default.nix
+++ b/pkgs/applications/virtualization/seabios/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchgit, acpica-tools, python3 }:
+{ lib, stdenv, fetchgit, acpica-tools, python3
+, csm ? true # whether to build SeaBIOS as an UEFI Compatibility Support Module
+, tsc ? true # whether to enable the TSC timer
+}:
+
+let
+  toYesNo = b: if b then "y" else "n";
+in
 
 stdenv.mkDerivation rec {
 
@@ -20,19 +27,18 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "pic" "stackprotector" "fortify" ];
 
   configurePhase = ''
-    # build SeaBIOS for CSM
     cat > .config << EOF
-    CONFIG_CSM=y
+    CONFIG_CSM=${toYesNo csm}
+    CONFIG_TSC_TIMER=${toYesNo tsc}
     CONFIG_QEMU_HARDWARE=y
-    CONFIG_PERMIT_UNALIGNED_PCIROM=y
     EOF
 
     make olddefconfig
   '';
 
   installPhase = ''
-    mkdir $out
-    cp out/Csm16.bin $out/Csm16.bin
+    mkdir "$out"
+    cp out/${if csm then "Csm16.bin" else "bios.bin"} "$out"/
   '';
 
   meta = with lib; {
