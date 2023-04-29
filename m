From: "Thomas Bach" <info@thomasbach.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] (mfcl8690cdwlpr): bump 1.3 -> 1.5 and add new maintainer
Date: Sat, 29 Apr 2023 05:49:28 +0000
Message-ID: <228853.patch.1fc91df1b669@nixpkgs.nixlore.dev>
In-Reply-To: <228853@nixpkgs.nixlore.dev>
References: <228853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228853/commits/1fc91df1b669173f0d59ada006dfdf548a8348d1
X-GitHub-Login: thomasbach-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/cups/drivers/mfcl8690cdwlpr/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix b/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix
index f290b9563cc7..1946bc9e67e4 100644
--- a/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix
+++ b/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix
@@ -3,16 +3,17 @@ makeWrapper, perl, pkgs, lib, stdenv, which }:
 
 stdenv.mkDerivation rec {
   pname = "mfcl8690cdwlpr";
-  version = "1.3.0-0";
+  version = "1.5.0-0";
 
   src = fetchurl {
     url = "http://download.brother.com/welcome/dlf103241/${pname}-${version}.i386.deb";
-    sha256 = "0x8zd4b1psmw1znp2ibncs37xm5mljcy9yza2rx8jm8lp0a3l85v";
+    sha256 = "05kmw9s82xbybmglcj286ynyb581zj4l94fijdq1wljx30x9rvmj";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper ];
 
   dontUnpack = true;
+  libPath = lib.makeLibraryPath [stdenv.cc.cc];
 
   installPhase = ''
     dpkg-deb -x $src $out
@@ -29,10 +30,11 @@ stdenv.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath [
       coreutils file ghostscript gnugrep gnused which
       ]}
-
-    # need to use i686 glibc here, these are 32bit proprietary binaries
-    interpreter=${pkgs.pkgsi686Linux.glibc}/lib/ld-linux.so.2
-    patchelf --set-interpreter "$interpreter" $dir/lpd/brmfcl8690cdwfilter
+    interpreter="$(cat $NIX_CC/nix-support/dynamic-linker)"
+    patchelf --set-interpreter "$interpreter" --set-rpath "${libPath}" $dir/lpd/x86_64/brmfcl8690cdwfilter
+    ln $dir/lpd/x86_64/brmfcl8690cdwfilter $dir/lpd/brmfcl8690cdwfilter
+    patchelf --set-interpreter "$interpreter" $dir/lpd/x86_64/brprintconf_mfcl8690cdw
+    ln $dir/lpd/x86_64/brprintconf_mfcl8690cdw $dir/lpd/brprintconf_mfcl8690cdw
   '';
 
   meta = {
@@ -40,7 +42,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.brother.com/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.thomasbach-dev ];
     platforms = [ "x86_64-linux" "i686-linux" ];
   };
 }
