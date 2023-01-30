From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cinnamon.cinnamon-common: unbreak calendar-server
Date: Mon, 30 Jan 2023 11:45:39 +0000
Message-ID: <213561.patch.bdc6404b0f8b@nixpkgs.nixlore.dev>
In-Reply-To: <213561@nixpkgs.nixlore.dev>
References: <213561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213561/commits/bdc6404b0f8bea200b3633431814d700c612b04b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported in issue 213728. With this change you can see
list of your EDS events in your calendar applet.
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 2 ++
 pkgs/desktops/cinnamon/cinnamon-common/default.nix       | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index a693f3e2379a..b910c09fd836 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -109,6 +109,7 @@ in
         xapp
       ];
       services.cinnamon.apps.enable = mkDefault true;
+      services.gnome.evolution-data-server.enable = true;
       services.gnome.glib-networking.enable = true;
       services.gnome.gnome-keyring.enable = true;
       services.gvfs.enable = true;
@@ -232,6 +233,7 @@ in
         # external apps shipped with linux-mint
         hexchat
         gnome-calculator
+        gnome-calendar
         gnome-screenshot
       ] config.environment.cinnamon.excludePackages;
     })
diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 76d91a2076de..bd2e2a32cd76 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -7,6 +7,7 @@
 , cinnamon-session
 , cinnamon-translations
 , cjs
+, evolution-data-server
 , fetchFromGitHub
 , gdk-pixbuf
 , gettext
@@ -91,6 +92,7 @@ stdenv.mkDerivation rec {
     cinnamon-menus
     cjs
     dbus
+    evolution-data-server # for calendar-server
     gdk-pixbuf
     glib
     gsound
