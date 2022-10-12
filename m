From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] parlatype: disable pocketsphinx integration
Date: Wed, 12 Oct 2022 14:58:16 +0000
Message-ID: <195672.patch.47aba9bc7684@nixpkgs.nixlore.dev>
In-Reply-To: <195672@nixpkgs.nixlore.dev>
References: <195672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195672/commits/47aba9bc768436e8ad94c15537d5a1b5620bd500
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81738843e9511ef7609a46496ea8b07cacde1107)
---
 pkgs/applications/audio/parlatype/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
index c1bb1102bf1b..ca18acd048cd 100644
--- a/pkgs/applications/audio/parlatype/default.nix
+++ b/pkgs/applications/audio/parlatype/default.nix
@@ -33,8 +33,6 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
     gst_all_1.gst-libav
-    sphinxbase
-    pocketsphinx
     glib
     gsettings-desktop-schemas
     hicolor-icon-theme
@@ -47,6 +45,8 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
+  mesonFlags = [ "-Dasr=false" ];
+
   buildPhase = ''
     export GST_PLUGIN_SYSTEM_PATH_1_0="$out/lib/gstreamer-1.0/:$GST_PLUGIN_SYSTEM_PATH_1_0"
   '';
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://gkarsay.github.io/parlatype/";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.melchips ];
+    maintainers = with maintainers; [ alexshpilkin melchips ];
     platforms = platforms.linux;
   };
 }
