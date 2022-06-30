From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nicotine-plus: 3.2.1 -> 3.2.2
Date: Thu, 30 Jun 2022 19:04:20 +0000
Message-ID: <179739.patch.7c150316214d@nixpkgs.nixlore.dev>
In-Reply-To: <179739@nixpkgs.nixlore.dev>
References: <179739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179739/commits/7c150316214da82f44442acd2ccba59bf2548727
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #179349
---
 .../soulseek/nicotine-plus/default.nix        | 39 ++++++++++++-------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
index 0c614f43f850..4daf11595efa 100644
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
@@ -1,29 +1,36 @@
-{ stdenv, lib, fetchFromGitHub, python3Packages, gettext, gdk-pixbuf
-, gobject-introspection, gtk3, wrapGAppsHook }:
-
-with lib;
+{ lib
+, stdenv
+, fetchFromGitHub
+, wrapGAppsHook
+, gdk-pixbuf
+, gettext
+, gobject-introspection
+, gtk3
+, python3Packages
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "nicotine-plus";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
-    owner = "Nicotine-Plus";
+    owner = "nicotine-plus";
     repo = "nicotine-plus";
     rev = version;
-    hash = "sha256-3NXlNd3Zy++efnvcnfIOUP83mdJ5h8BmE4a2uWn5CPQ=";
+    sha256 = "sha256-aD5LQ0l6bet/iQKiu1mta4fUeijfip9IdzbGnTkCNdQ=";
   };
 
   nativeBuildInputs = [ gettext wrapGAppsHook ];
 
-  propagatedBuildInputs = [ gtk3 gdk-pixbuf gobject-introspection ]
-    ++ (with python3Packages; [ pygobject3 ]);
-
+  propagatedBuildInputs = [
+    gdk-pixbuf
+    gobject-introspection
+    gtk3
+    python3Packages.pygobject3
+  ];
 
   postInstall = ''
     ln -s $out/bin/nicotine $out/bin/nicotine-plus
-    test -e $out/share/applications/org.nicotine_plus.Nicotine.desktop && exit 1
-    install -D data/org.nicotine_plus.Nicotine.desktop -t $out/share/applications
   '';
 
   preFixup = ''
@@ -34,12 +41,16 @@ python3Packages.buildPythonApplication rec {
 
   doCheck = false;
 
-  meta = {
+  meta = with lib; {
     broken = stdenv.isDarwin;
     description = "A graphical client for the SoulSeek peer-to-peer system";
+    longDescription = ''
+      Nicotine+ aims to be a pleasant, free and open source (FOSS) alternative
+      to the official Soulseek client, providing additional functionality while
+      keeping current with the Soulseek protocol.
+    '';
     homepage = "https://www.nicotine-plus.org";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ehmry klntsky ];
-    platforms = platforms.unix;
   };
 }
