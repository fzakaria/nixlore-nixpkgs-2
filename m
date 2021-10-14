From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Removed top-level "with lib" expression
Date: Thu, 14 Oct 2021 09:29:46 +0000
Message-ID: <141616.patch.89f906905adc@nixpkgs.nixlore.dev>
In-Reply-To: <141616@nixpkgs.nixlore.dev>
References: <141616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141616/commits/89f906905adcb2a33778b95424a82fb2674191d5
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/ventoy-bin/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
index d0965c9349eb..0bd8fbd04f34 100644
--- a/pkgs/tools/cd-dvd/ventoy-bin/default.nix
+++ b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
@@ -5,9 +5,6 @@
 , withQt5 ? false, qt5
 }:
 
-
-with lib;
-
 let arch = {
   x86_64-linux = "x86_64";
   i686-linux = "i386";
@@ -22,10 +19,10 @@ in stdenv.mkDerivation rec {
   version = "1.0.54";
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ]
-    ++ optional withQt5 qt5.wrapQtAppsHook;
+    ++ lib.optional withQt5 qt5.wrapQtAppsHook;
   buildInputs = [ hexdump exfat dosfstools e2fsprogs xz util-linux bash parted ]
-    ++ optional withGtk3 gtk3
-    ++ optional withQt5 qt5.qtbase;
+    ++ lib.optional withGtk3 gtk3
+    ++ lib.optional withQt5 qt5.qtbase;
 
   src = fetchurl {
     url = "https://github.com/ventoy/Ventoy/releases/download/v${version}/ventoy-${version}-linux.tar.gz";
@@ -84,18 +81,18 @@ in stdenv.mkDerivation rec {
                     --prefix PATH : "${lib.makeBinPath buildInputs}" \
                     --run "cd '$VENTOY_PATH' || exit 1"
     done
-  '' + optionalString (withGtk3 || withQt5) ''
+  '' + lib.optionalString (withGtk3 || withQt5) ''
     echo "${defaultGuiType}" > "$VENTOY_PATH/ventoy_gui_type"
     makeWrapper "$VENTOY_PATH/VentoyGUI.$ARCH" "$out/bin/ventoy-gui" \
                 --prefix PATH : "${lib.makeBinPath buildInputs}" \
                 --run "cd '$VENTOY_PATH' || exit 1"
-  '' + optionalString (!withGtk3) ''
+  '' + lib.optionalString (!withGtk3) ''
     rm "$out"/share/ventoy/tool/"$ARCH"/Ventoy2Disk.gtk3
-  '' + optionalString (!withQt5) ''
+  '' + lib.optionalString (!withQt5) ''
     rm "$out"/share/ventoy/tool/"$ARCH"/Ventoy2Disk.qt5
   '';
 
-  meta = {
+  meta = with lib; {
     description = "An open source tool to create bootable USB drive for ISO/WIM/IMG/VHD(x)/EFI files";
     longDescription = ''
       An open source tool to create bootable USB drive for
