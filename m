From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] byzanz: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:21:15 +0000
Message-ID: <601524.patch.ceb1fb0acb7c@nixpkgs.nixlore.dev>
In-Reply-To: <601524@nixpkgs.nixlore.dev>
References: <601524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601524/commits/ceb1fb0acb7c2afc13669f209aede5f9bd10f4ec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/by/byzanz/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/by/byzanz/package.nix b/pkgs/by-name/by/byzanz/package.nix
index c35d759f785a..7be7f7b75715 100644
--- a/pkgs/by-name/by/byzanz/package.nix
+++ b/pkgs/by-name/by/byzanz/package.nix
@@ -47,15 +47,20 @@ stdenv.mkDerivation {
     cp ${gettext}/share/gettext/m4/nls.m4 macros/
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     intltool
-  ];
-  buildInputs = [
     which
     gnome-common
-    glib
+    glib # glib-gettextize and its m4 macros for autogen.sh
     libtool
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    glib
     cairo
     gtk3
     xwininfo
@@ -68,7 +73,6 @@ stdenv.mkDerivation {
     gst-plugins-good
     gst-plugins-ugly
     gst-libav
-    wrapGAppsHook3
   ]);
 
   meta = {
