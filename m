From: "Hernawan Faiz Abdillah" <hernawan.faiz.abdillah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhythmbox: fix python plugin PYTHONPATH
Date: Sun, 06 Mar 2022 07:48:20 +0000
Message-ID: <162976.patch.e5132de7db87@nixpkgs.nixlore.dev>
In-Reply-To: <162976@nixpkgs.nixlore.dev>
References: <162976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162976/commits/e5132de7db8730b08d64380d01f2bc29cfe863ce
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rhythmbox/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/audio/rhythmbox/default.nix b/pkgs/applications/audio/rhythmbox/default.nix
index 4898648599c3..2f35f1fe65ca 100644
--- a/pkgs/applications/audio/rhythmbox/default.nix
+++ b/pkgs/applications/audio/rhythmbox/default.nix
@@ -10,6 +10,7 @@
 , libnotify
 , libdmapsharing
 , gnome
+, gobject-introspection
 , totem-pl-parser
 , tdb
 , json-glib
@@ -65,6 +66,9 @@ in stdenv.mkDerivation rec {
     totem-pl-parser
     gnome.adwaita-icon-theme
 
+    gobject-introspection
+    python3.pkgs.pygobject3
+
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
@@ -83,6 +87,12 @@ in stdenv.mkDerivation rec {
     "--with-libsecret"
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "${python3.pkgs.pygobject3}/${python3.sitePackages}:$out/lib/rhythmbox/plugins/"
+    )
+  '';
+
   enableParallelBuilding = true;
 
   passthru = {
