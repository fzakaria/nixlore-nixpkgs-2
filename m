From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] xfce.xfce4-notifyd: 0.6.5 -> 0.8.2
Date: Wed, 15 Mar 2023 07:41:10 +0000
Message-ID: <221278.patch.351f24b3e0ec@nixpkgs.nixlore.dev>
In-Reply-To: <221278@nixpkgs.nixlore.dev>
References: <221278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221278/commits/351f24b3e0ec16432cb569b60379c08fe8ac961d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-notifyd/-/compare/xfce4-notifyd-0.6.5...xfce4-notifyd-0.8.2
---
 .../desktops/xfce/applications/xfce4-notifyd/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix b/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix
index b579e070076d..8d75389b079d 100644
--- a/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-notifyd/default.nix
@@ -2,9 +2,11 @@
 , mkXfceDerivation
 , glib
 , gtk3
+, libcanberra-gtk3
 , libnotify
 , libxfce4ui
 , libxfce4util
+, sqlite
 , xfce4-panel
 , xfconf
 }:
@@ -12,16 +14,18 @@
 mkXfceDerivation {
   category = "apps";
   pname = "xfce4-notifyd";
-  version = "0.6.5";
+  version = "0.8.2";
 
-  sha256 = "sha256-NUEqQk9EcDl23twbo+DUt7QYZrPmWpsRzmi5wIdolqw=";
+  sha256 = "sha256-M8L2HWTuQDl/prD7s6uptkW4XDscpk6fc+epoxjFNS8=";
 
   buildInputs = [
     gtk3
     glib
+    libcanberra-gtk3
     libnotify
     libxfce4ui
     libxfce4util
+    sqlite
     xfce4-panel
     xfconf
   ];
@@ -30,6 +34,7 @@ mkXfceDerivation {
 
   configureFlags = [
     "--enable-dbus-start-daemon"
+    "--enable-sound"
   ];
 
   meta = with lib; {
