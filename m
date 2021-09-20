From: "Benjamin Asbach" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bottles: add missing dependencies `pciutils` and `xdg-utils`
Date: Mon, 20 Sep 2021 00:36:05 +0000
Message-ID: <138594.patch.32ef1184d98e@nixpkgs.nixlore.dev>
In-Reply-To: <138594@nixpkgs.nixlore.dev>
References: <138594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138594/commits/32ef1184d98e1b48a92d9b86b9679ee53164fd02
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `pciutils` is needed to apply workarounds for `nvidia` graphic cards
* `xdg-utils` is used to enable opening a file dialog via `xdg-open`
---
 pkgs/applications/misc/bottles/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index 01455c1cd45f..30b1c8784566 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -2,7 +2,7 @@
 , meson, ninja, pkg-config, wrapGAppsHook
 , desktop-file-utils, gsettings-desktop-schemas, libnotify, libhandy
 , python3Packages, gettext
-, appstream-glib, gdk-pixbuf, glib, gobject-introspection, gspell, gtk3
+, appstream-glib, gdk-pixbuf, glib, gobject-introspection, gspell, gtk3, pciutils, xdg-utils
 , steam-run-native
 }:
 
@@ -53,7 +53,11 @@ python3Packages.buildPythonApplication rec {
     gst-python
     liblarch
     patool
-  ] ++ [ steam-run-native ];
+  ] ++ [
+    steam-run-native
+    pciutils
+    xdg-utils
+  ];
 
   format = "other";
   strictDeps = false; # broken with gobject-introspection setup hook, see https://github.com/NixOS/nixpkgs/issues/56943
