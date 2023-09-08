From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra: depend on libappindicator
Date: Fri, 08 Sep 2023 12:11:52 +0000
Message-ID: <254018.patch.96c8c39a9d32@nixpkgs.nixlore.dev>
In-Reply-To: <254018@nixpkgs.nixlore.dev>
References: <254018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254018/commits/96c8c39a9d32b7ca0711622b4131765dde66ec7d
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, xpra client does not show tray icon in wayland-based
desktops.
---
 pkgs/tools/X11/xpra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index f43196644c7d..e77273c6084c 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -16,6 +16,7 @@
 , gobject-introspection
 , gst_all_1
 , gtk3
+, libappindicator
 , libfakeXinerama
 , librsvg
 , libvpx
@@ -118,6 +119,7 @@ in buildPythonApplication rec {
     gdk-pixbuf
     glib
     gtk3
+    libappindicator
     librsvg
     libvpx
     libwebp
