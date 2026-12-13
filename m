From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pantheon.elementary-tasks: 6.3.3 -> 8.0.0
Date: Sun, 13 Dec 2026 09:23:57 +0000
Message-ID: <601757.patch.dd36455e65da@nixpkgs.nixlore.dev>
In-Reply-To: <601757@nixpkgs.nixlore.dev>
References: <601757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601757/commits/dd36455e65daecc50b69f92f2473ee62fdd7340a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/tasks/compare/6.3.3...8.0.0
---
 .../apps/elementary-tasks/default.nix         | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-tasks/default.nix b/pkgs/desktops/pantheon/apps/elementary-tasks/default.nix
index 757b07786fee..9edee3e9b2c1 100644
--- a/pkgs/desktops/pantheon/apps/elementary-tasks/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-tasks/default.nix
@@ -7,29 +7,27 @@
   ninja,
   pkg-config,
   vala,
-  wrapGAppsHook3,
-  clutter-gtk,
+  wrapGAppsHook4,
   evolution-data-server,
-  granite,
   geoclue2,
   geocode-glib_2,
-  gtk3,
-  libchamplain_libsoup3,
-  libgee,
-  libhandy,
+  granite7,
+  gtk4,
+  libadwaita,
   libical,
-  libportal-gtk3,
+  libportal-gtk4,
+  libshumate,
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-tasks";
-  version = "6.3.3";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "tasks";
     rev = version;
-    hash = "sha256-xOMS4Zwfl7TLHvm8Zn6wQ4ZoMg+Yuci+cTpUVG+liss=";
+    hash = "sha256-rQEDd2yPvpX5W1FiaaDKVrqqWtXUvTubJQvNlsO4gH4=";
   };
 
   nativeBuildInputs = [
@@ -37,21 +35,19 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
-    clutter-gtk
     evolution-data-server
-    granite
     geoclue2
     geocode-glib_2
-    gtk3
-    libchamplain_libsoup3
-    libgee
-    libhandy
+    granite7
+    gtk4
+    libadwaita
     libical
-    libportal-gtk3
+    libportal-gtk4
+    libshumate
   ];
 
   passthru = {
