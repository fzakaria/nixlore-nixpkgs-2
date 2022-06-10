From: "hexchen" <hexchen@lilwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-kyodialog3: fix package again
Date: Fri, 10 Jun 2022 11:26:01 +0000
Message-ID: <177166.patch.818841031ec7@nixpkgs.nixlore.dev>
In-Reply-To: <177166@nixpkgs.nixlore.dev>
References: <177166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177166/commits/818841031ec770a055a83d736db0743b86dfeab2
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/kyodialog3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/cups/drivers/kyodialog3/default.nix b/pkgs/misc/cups/drivers/kyodialog3/default.nix
index 5a17f88a725c..4e7469d96aa3 100644
--- a/pkgs/misc/cups/drivers/kyodialog3/default.nix
+++ b/pkgs/misc/cups/drivers/kyodialog3/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchzip, cups, autoPatchelfHook
+{ stdenv, lib, cups, autoPatchelfHook
 
   # Can either be "EU" or "Global"; it's unclear what the difference is
   , region ? "Global", qt4
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   dontStrip = true;
 
-  src = fetchzip {
+  src = fetchTarball {
     url = "https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/Kyocera_Linux_PPD_Ver_${lib.replaceChars ["."] ["_"] version}_tar_gz.download.gz";
     sha256 = "11znnlkfssakml7w80gxlz1k59f3nvhph91fkzzadnm9i7a8yjal";
   };
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     description = "CUPS drivers for several Kyocera printers";
     homepage = "https://www.kyoceradocumentsolutions.com";
     license = licenses.unfree;
-    maintainers = [ maintainers.steveej ];
+    maintainers = [ maintainers.steveej maintainers.hexchen ];
     platforms = platforms.linux;
   };
 }
