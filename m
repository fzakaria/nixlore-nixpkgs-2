From: "reixn" <reixn@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quartus-prime-lite : 20.1.1.720 -> 22.1std.0.915 ModelSim is replaced by Questa Add missing dependencies: dbus, libcrypt Fix icon path
Date: Sun, 04 Dec 2022 05:17:04 +0000
Message-ID: <204401.patch.dfe0258be3cf@nixpkgs.nixlore.dev>
In-Reply-To: <204401@nixpkgs.nixlore.dev>
References: <204401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204401/commits/dfe0258be3cfc9a8e740ea43d4324d4a372c0dc2
X-GitHub-Login: reixn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/quartus-prime/default.nix         | 12 +++++----
 .../editors/quartus-prime/quartus.nix         | 26 ++++++++++---------
 2 files changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index d8e57fdb508f..d65c0b87848c 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -22,6 +22,8 @@ in buildFHSUserEnv rec {
     xorg.libICE
     xorg.libSM
     zlib
+    dbus
+    libxcrypt
     # qsys requirements
     xorg.libXtst
     xorg.libXi
@@ -58,17 +60,17 @@ in buildFHSUserEnv rec {
       "generate" "edit" "script"
     ];
     # Should we install all executables ?
-    modelsimExecutables = map (c: "modelsim_ase/bin/${c}") [
+    questaExecutables = map (c: "questa_fse/bin/${c}") [
       "vsim" "vlog" "vlib"
     ];
   in ''
-    mkdir -p $out/share/applications $out/share/icons/128x128
+    mkdir -p $out/share/applications $out/share/icons/hicolor/64x64/apps
     ln -s ${desktopItem}/share/applications/* $out/share/applications
-    ln -s ${unwrapped}/licenses/images/dc_quartus_panel_logo.png $out/share/icons/128x128/quartus.png
+    ln -s ${unwrapped}/quartus/adm/quartusii.png $out/share/icons/hicolor/64x64/apps/quartus.png
 
-    mkdir -p $out/quartus/bin $out/quartus/sopc_builder/bin $out/modelsim_ase/bin
+    mkdir -p $out/quartus/bin $out/quartus/sopc_builder/bin $out/questa_fse/bin
     WRAPPER=$out/bin/${name}
-    EXECUTABLES="${lib.concatStringsSep " " (quartusExecutables ++ qsysExecutables ++ modelsimExecutables)}"
+    EXECUTABLES="${lib.concatStringsSep " " (quartusExecutables ++ qsysExecutables ++ questaExecutables)}"
     for executable in $EXECUTABLES; do
         echo "#!${stdenv.shell}" >> $out/$executable
         echo "$WRAPPER ${unwrapped}/$executable \"\$@\"" >> $out/$executable
diff --git a/pkgs/applications/editors/quartus-prime/quartus.nix b/pkgs/applications/editors/quartus-prime/quartus.nix
index 134a7807e0b3..f8c96287e860 100644
--- a/pkgs/applications/editors/quartus-prime/quartus.nix
+++ b/pkgs/applications/editors/quartus-prime/quartus.nix
@@ -25,20 +25,22 @@ let
   ) deviceIds;
 
   componentHashes = {
-    "arria_lite" = "140jqnb97vrxx6398cpgpw35zrrx3z5kv1x5gr9is1xdbnf4fqhy";
-    "cyclone" = "116kf69ryqcmlc2k8ra0v32jy7nrk7w4s5z3yll7h3c3r68xcsfr";
-    "cyclone10lp" = "07wpgx9bap6rlr5bcmr9lpsxi3cy4yar4n3pxfghazclzqfi2cyl";
-    "cyclonev" = "11baa9zpmmfkmyv33w1r57ipf490gnd3dpi2daripf38wld8lgak";
-    "max" = "1zy2d42dqmn97fwmv4x6pmihh4m23jypv3nd830m1mj7jkjx9kcq";
-    "max10" = "1hvi9cpcjgbih3l6nh8x1vsp0lky5ax85jb2yqmzla80n7dl9ahs";
+    "arria_lite" = "0bnxi43b6cbaw3fn461ggbgqww9sxyki7h5wmlm3nvbj6iwfbqf2";
+    "cyclone" = "04n128gyjzax90d16bc5qmjgb2wbp9vvqkgm2wd84fm9dci6jgds";
+    "cyclone10lp" = "0w82vwspw02kyf4gp4w46q27ff2nkhlp8v7whi4qm4136rn55zlh";
+    "cyclonev" = "0xgl9g7p491vbv39km97qp66rzfgfxsax4sf437hnkv3395bal4i";
+    "max" = "06n2m92hsspzkdm47i3wg87h92g0smzchfm2mb5adqvins3wvj42";
+    "max10" = "04q1nks44rrhxlzshh68hdlbxza3n8b4v0dbf5ngzyl909qgkzla";
   };
 
-  version = "20.1.1.720";
+  version = "22.1std.0.915";
+  urlFirst = "22.1std";
+  urlSecond = "915";
 
   download = {name, sha256}: fetchurl {
     inherit name sha256;
     # e.g. "20.1.1.720" -> "20.1std.1/720"
-    url = "https://downloads.intel.com/akdlm/software/acdsinst/${lib.versions.majorMinor version}std.${lib.versions.patch version}/${lib.elemAt (lib.splitVersion version) 3}/ib_installers/${name}";
+    url = "https://downloads.intel.com/akdlm/software/acdsinst/${urlFirst}/${urlSecond}/ib_installers/${name}";
   };
 
 in stdenv.mkDerivation rec {
@@ -47,10 +49,10 @@ in stdenv.mkDerivation rec {
 
   src = map download ([{
     name = "QuartusLiteSetup-${version}-linux.run";
-    sha256 = "0mjp1rg312dipr7q95pb4nf4b8fwvxgflnd1vafi3g9cshbb1c3k";
+    sha256 = "0h46s1d5dncmkrpjynqf3l4x7m6ch3d99lyh91sxgqg97ljrx9hl";
   } {
-    name = "ModelSimSetup-${version}-linux.run";
-    sha256 = "1cqgv8x6vqga8s4v19yhmgrr886rb6p7sbx80528df5n4rpr2k4i";
+    name = "QuestaSetup-${version}-linux.run";
+    sha256 = "1aqlh4xif96phmsp8ll73bn9nrd6zakhsf4c0cbc44j80fjwj6qx";
   }] ++ (map (id: {
     name = "${id}-${version}.qdz";
     sha256 = lib.getAttr id componentHashes;
@@ -73,7 +75,7 @@ in stdenv.mkDerivation rec {
       "quartus_help"
       "quartus_update"
       # not modelsim_ase
-      "modelsim_ae"
+      "questa_fe"
     ] ++ (lib.attrValues unsupportedDeviceIds);
   in ''
       ${lib.concatMapStringsSep "\n" copyInstaller installers}
