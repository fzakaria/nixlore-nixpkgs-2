From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: revert to fat format
Date: Mon, 09 Nov 2020 14:22:06 +0000
Message-ID: <102946.c724043674@nixpkgs.nixlore.dev>
In-Reply-To: <102946@nixpkgs.nixlore.dev>
References: <102946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102946#issuecomment-724043674
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been a new glib release since, currently testing

```patch
diff --git a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
index 1300f7a7503..0695aeb2cb8 100644
--- a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
@@ -94,6 +94,14 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    (glib.overrideAttrs (attrs: rec {
+      inherit (attrs) pname;
+      version = "2.66.2";
+      src = fetchurl {
+        url = "mirror://gnome/sources/glib/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+        sha256 = "1i0pd8y6xz64qlzfj73wxyqp0x7x9j6mwf4gj6ggil4d9vnhnfgc";
+      };
+    }))
     accountsservice
     adwaita-icon-theme
     cheese
@@ -103,7 +111,6 @@ stdenv.mkDerivation rec {
     colord-gtk
     fontconfig
     gdk-pixbuf
-    glib
     glib-networking
     gnome-bluetooth
     gnome-desktop
diff --git a/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix
index 3c039bc6310..cc21910d3d6 100644
--- a/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix
@@ -76,8 +76,15 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    (glib.overrideAttrs (attrs: rec {
+      inherit (attrs) pname;
+      version = "2.66.2";
+      src = fetchurl {
+        url = "mirror://gnome/sources/glib/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+        sha256 = "1i0pd8y6xz64qlzfj73wxyqp0x7x9j6mwf4gj6ggil4d9vnhnfgc";
+      };
+    }))
     gtk3
-    glib
     gsettings-desktop-schemas
     modemmanager
     networkmanager
```
