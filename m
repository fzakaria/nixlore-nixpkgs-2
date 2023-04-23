From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xfce.xfce4-dict: 0.8.4 -> 0.8.5
Date: Sun, 23 Apr 2023 03:38:18 +0000
Message-ID: <227734.patch.6537121e53c7@nixpkgs.nixlore.dev>
In-Reply-To: <227734@nixpkgs.nixlore.dev>
References: <227734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227734/commits/6537121e53c76c73f8e1aaa65954e998731f2b86
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-dict/-/compare/xfce4-dict-0.8.4...xfce4-dict-0.8.5
---
 .../xfce/applications/xfce4-dict/default.nix  | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-dict/default.nix b/pkgs/desktops/xfce/applications/xfce4-dict/default.nix
index 989d07a44f65..65431b3917d9 100644
--- a/pkgs/desktops/xfce/applications/xfce4-dict/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-dict/default.nix
@@ -1,11 +1,19 @@
-{ lib, mkXfceDerivation, automakeAddFlags, gtk3, libxfce4ui, libxfce4util, xfce4-panel }:
+{ lib
+, mkXfceDerivation
+, automakeAddFlags
+, glib
+, gtk3
+, libxfce4ui
+, libxfce4util
+, xfce4-panel
+}:
 
 mkXfceDerivation {
   category = "apps";
   pname = "xfce4-dict";
-  version = "0.8.4";
+  version = "0.8.5";
 
-  sha256 = "sha256-UEkHB+i6hkTTjX62GCnr4uiCdZANuffSx2Nb2DF/pT4=";
+  sha256 = "sha256-sU9V2cQUFG5571c7xrVSDCxanAbbnCUg2YLZ2uzoPJ0=";
 
   patches = [ ./configure-gio.patch ];
 
@@ -15,7 +23,13 @@ mkXfceDerivation {
     automakeAddFlags lib/Makefile.am libdict_la_CFLAGS GIO_CFLAGS
   '';
 
-  buildInputs = [ gtk3 libxfce4ui libxfce4util xfce4-panel ];
+  buildInputs = [
+    glib
+    gtk3
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+  ];
 
   meta = with lib; {
     description = "A Dictionary Client for the Xfce desktop environment";
