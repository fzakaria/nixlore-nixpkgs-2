From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minder: 1.11.3 -> 1.13.1
Date: Thu, 26 Aug 2021 12:28:14 +0000
Message-ID: <135787.patch.1323718753e4@nixpkgs.nixlore.dev>
In-Reply-To: <135787@nixpkgs.nixlore.dev>
References: <135787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135787/commits/1323718753e4e5be1fc440ee9cbea7e2f4852640
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/minder/default.nix | 61 ++++++++++++++++++-----
 1 file changed, 49 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/minder/default.nix b/pkgs/applications/misc/minder/default.nix
index 16fa17609e1e..607eeb5eaa3c 100644
--- a/pkgs/applications/misc/minder/default.nix
+++ b/pkgs/applications/misc/minder/default.nix
@@ -1,24 +1,62 @@
-{ lib, stdenv, fetchFromGitHub
-, pkg-config, meson, ninja, python3
-, wrapGAppsHook, vala, shared-mime-info
-, cairo, pantheon, glib, gtk3, libxml2, libgee, libarchive
-, discount, gtksourceview3
+{ lib
+, stdenv
+, fetchFromGitHub
+, desktop-file-utils
+, meson
+, ninja
+, pkg-config
+, python3
+, shared-mime-info
+, vala
+, wrapGAppsHook
+, cairo
+, discount
+, glib
+, gtk3
+, gtksourceview4
 , hicolor-icon-theme # for setup-hook
+, libarchive
+, libgee
+, libhandy
+, libxml2
+, pantheon
 }:
 
 stdenv.mkDerivation rec {
   pname = "minder";
-  version = "1.11.3";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "phase1geo";
     repo = pname;
     rev = version;
-    sha256 = "137kyf82n5a2v0cm9q02rhv8rmbjgnj60h64prq90h0d42prj3gd";
+    sha256 = "07mq595c1vxwsnwkr2zdci0r06yhs75ph2db09mc63k5fjvi8rya";
   };
 
-  nativeBuildInputs = [ pkg-config meson ninja python3 wrapGAppsHook vala shared-mime-info ];
-  buildInputs = [ cairo pantheon.granite glib gtk3 libxml2 libgee libarchive hicolor-icon-theme discount gtksourceview3 ];
+  nativeBuildInputs = [
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    python3
+    shared-mime-info
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    cairo
+    discount
+    glib
+    gtk3
+    gtksourceview4
+    hicolor-icon-theme
+    libarchive
+    libgee
+    libhandy
+    libxml2
+    pantheon.granite
+  ];
 
   postPatch = ''
     chmod +x meson/post_install.py
@@ -32,11 +70,10 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Mind-mapping application for Elementary OS";
+    description = "Mind-mapping application for elementary OS";
     homepage = "https://github.com/phase1geo/Minder";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ dtzWill ];
+    maintainers = with maintainers; [ dtzWill ] ++ teams.pantheon.members;
   };
 }
-
