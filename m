From: "umu" <null@null.null>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add mfcj1205w drvier fix some stuff
Date: Sat, 12 Aug 2023 22:36:32 +0000
Message-ID: <248793.patch.485f7eaf19c5@nixpkgs.nixlore.dev>
In-Reply-To: <248793@nixpkgs.nixlore.dev>
References: <248793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248793/commits/485f7eaf19c5401b1fc12012d4f56d5085022c12
X-GitHub-Login: saori-yuko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cups/drivers/brother/mfcj1205w/default.nix   | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix b/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
index 28145a084b74..524862171d92 100644
--- a/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
+++ b/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
@@ -1,5 +1,4 @@
-{ pkgsi686Linux
-, stdenv
+{ stdenv
 , fetchurl
 , dpkg
 , makeWrapper
@@ -22,7 +21,7 @@ let
   reldir = "opt/brother/Printers/${model}/";
 
 in rec {
-  driver = pkgsi686Linux.stdenv.mkDerivation rec {
+  driver = stdenv.mkDerivation rec {
     inherit src version;
     name = "${model}drv-${version}";
 
@@ -40,9 +39,8 @@ in rec {
         --prefix PATH : ${lib.makeBinPath [
           coreutils ghostscript gnugrep gnused which
         ]}
-    # need to use i686 glibc here, these are 32bit proprietary binaries
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      $dir/lpd/i686/brmfcj1205wfilter
+      $dir/lpd/x86_64/brmfcj1205wfilter
     '';
 
     meta = {
@@ -50,8 +48,8 @@ in rec {
       homepage = "http://www.brother.com/";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.unfree;
-      platforms = [ "x86_64-linux" "i686-linux" ];
-      maintainers = [ lib.maintainers.steveej ];
+      platforms = [ "x86_64-linux" ];
+      maintainers = [ lib.maintainers.saori-yuko ];
     };
   };
 
@@ -83,8 +81,8 @@ in rec {
       homepage = "http://www.brother.com/";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.gpl2;
-      platforms = [ "x86_64-linux" "i686-linux" ];
-      maintainers = [ lib.maintainers.steveej ];
+      platforms = [ "x86_64-linux" ];
+      maintainers = [ lib.maintainers.saori-yuko ];
     };
   };
 }
