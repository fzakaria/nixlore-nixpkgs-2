From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbimager: add variants
Date: Sat, 28 May 2022 09:37:59 +0000
Message-ID: <175096.patch.ea2bb80d0302@nixpkgs.nixlore.dev>
In-Reply-To: <175096@nixpkgs.nixlore.dev>
References: <175096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175096/commits/ea2bb80d0302cc06b2a1de0691cd182f4c75f174
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usbimager is now using X11 as it is more compatible
usbimager-wo uses X11 and provides a write-only interface
usbimager-gtk uses GTK+
usbimager-gtk-wo uses GTK+ and provides write-only interface
---
 pkgs/tools/misc/usbimager/default.nix | 25 ++++++++++++++++---------
 pkgs/top-level/all-packages.nix       |  7 ++++++-
 2 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/usbimager/default.nix b/pkgs/tools/misc/usbimager/default.nix
index 1aac4c5c8024..652c2f57cfd1 100644
--- a/pkgs/tools/misc/usbimager/default.nix
+++ b/pkgs/tools/misc/usbimager/default.nix
@@ -1,15 +1,18 @@
 { lib, stdenv, fetchFromGitLab, pkg-config
-, withLibui ? true, gtk3
-, withUdisks ? stdenv.isLinux, udisks, glib
+, withLibui ? false, gtk3
+, withUdisks ? false, udisks, glib
+, withWriteOnly ? false
 , libX11 }:
 
 stdenv.mkDerivation rec {
-  pname = "usbimager";
+  pname = "usbimager"
+    + (if withLibui then "-gtk" else "-x11")
+    + (if withWriteOnly then "-wo" else "");
   version = "1.0.8";
 
   src = fetchFromGitLab {
     owner = "bztsrc";
-    repo = pname;
+    repo = "usbimager";
     rev = version;
     sha256 = "1j0g1anmdwc3pap3m4kfzqjfkn7q0vpmqniii2kcz7svs5h3ybga";
   };
@@ -17,9 +20,9 @@ stdenv.mkDerivation rec {
   sourceRoot = "source/src/";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = lib.optionals withUdisks [ udisks glib ]
-    ++ lib.optional (!withLibui) libX11
-    ++ lib.optional withLibui gtk3;
+  buildInputs = lib.optionals (withUdisks && stdenv.isLinux) [ udisks glib ]
+    ++ lib.optional withLibui gtk3
+    ++ lib.optional (!withLibui) libX11;
     # libui is bundled with the source of usbimager as a compiled static libary
 
   postPatch = ''
@@ -33,10 +36,14 @@ stdenv.mkDerivation rec {
 
   makeFlags =  [ "PREFIX=$(out)" ]
     ++ lib.optional withLibui "USE_LIBUI=yes"
-    ++ lib.optional withUdisks "USE_UDISKS2=yes";
+    ++ lib.optional (!withLibui) "USE_X11=yes"
+    ++ lib.optional (withUdisks && stdenv.isLinux) "USE_UDISKS2=yes"
+    ++ lib.optional withWriteOnly "USE_WRONLY=yes";
 
   meta = with lib; {
-    description = "A very minimal GUI app that can write compressed disk images to USB drives";
+    description = "A very minimal GUI app that can write compressed disk images to USB drives"
+      + (if withLibui then " (GTK+" else " (X11")
+      + (if withWriteOnly then ", write-only interface)" else ")");
     homepage = "https://gitlab.com/bztsrc/usbimager";
     license = licenses.mit;
     maintainers = with maintainers; [ vdot0x23 ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdfcf5ff5266..ff73230fe2ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4726,7 +4726,12 @@ with pkgs;
 
   usbview = callPackage ../tools/misc/usbview { };
 
-  usbimager = callPackage ../tools/misc/usbimager { };
+  usbimager-x11 = callPackage ../tools/misc/usbimager { };
+  usbimager-x11-wo = callPackage ../tools/misc/usbimager { withWriteOnly = true; };
+  usbimager-gtk = callPackage ../tools/misc/usbimager { withLibui = true; withUdisks = true; };
+  usbimager-gtk-wo = callPackage ../tools/misc/usbimager { withLibui = true; withUdisks = true; withWriteOnly = true; };
+  usbimager = usbimager-x11;
+  usbimager-wo = usbimager-x11-wo;
 
   uwuify = callPackage ../tools/misc/uwuify { };
 
