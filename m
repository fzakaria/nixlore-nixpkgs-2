From: "simeplejack-src" <44681794+simplejack-src@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce4-panel: 4.18.2 -> 4.19.0 libxfce4windowing: init at 4.19.1
Date: Tue, 28 Mar 2023 19:02:47 +0000
Message-ID: <223616.patch.20b3aeb6c20a@nixpkgs.nixlore.dev>
In-Reply-To: <223616@nixpkgs.nixlore.dev>
References: <223616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223616/commits/20b3aeb6c20ad184c2034d068c271ae8260ebaa2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update xfce4-panel to 4.19.0, libxfce4windowing is a new dependency (along with gtk-layer-shell).
---
 .../xfce/core/libxfce4windowing/default.nix   | 40 +++++++++++++++++++
 .../xfce/core/xfce4-panel/default.nix         |  9 ++++-
 pkgs/desktops/xfce/default.nix                |  2 +
 3 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/desktops/xfce/core/libxfce4windowing/default.nix

diff --git a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
new file mode 100644
index 000000000000..e576eff82455
--- /dev/null
+++ b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, mkXfceDerivation
+, gobject-introspection
+, gtk3
+, gdk-pixbuf
+, libwnck
+, wayland
+, wayland-protocols
+, wayland-scanner}:
+
+mkXfceDerivation {
+  category = "xfce";
+  pname = "libxfce4windowing";
+  version = "4.19.1";
+
+  sha256 = "sha256-vxdNHDVWBKuyU7JBbjRAsojbwwwl1y5eUSDzJSvUAqw=";
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wayland
+    wayland-protocols
+    wayland-scanner
+  ];
+
+  buildInputs =  [ gtk3 gdk-pixbuf libwnck ];
+
+  configureFlags = [
+    "--with-vendor-info='NixOS'"
+  ];
+
+  meta = with lib; {
+    description = ''
+      An abstraction library that attempts to present windowing concepts
+      (screens, toplevel windows, workspaces, etc.) in a
+      windowing-system-independent manner.
+    '';
+    license = with licenses; [ lgpl21Plus ];
+    maintainers = with maintainers; [ ] ++ teams.xfce.members;
+  };
+}
diff --git a/pkgs/desktops/xfce/core/xfce4-panel/default.nix b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
index ad14e1afadfa..704ad15cac94 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
@@ -11,6 +11,8 @@
 , tzdata
 , vala
 , xfconf
+, libxfce4windowing
+, gtk-layer-shell
 , isNixOS ? true
 , lndir
 , embedPlugins ? []
@@ -25,9 +27,9 @@ assert lib.assertMsg (if isNixOS
 mkXfceDerivation {
   category = "xfce";
   pname = "xfce4-panel";
-  version = "4.18.2";
+  version = "4.19.0";
 
-  sha256 = "sha256-kqc+5pClmAPEkyNWKj4uPgwFFKBDWrwFHqRDWjYrwa4=";
+  sha256 = "sha256-fm3xLNc53QY1H93hOJp5tEPXiP1ZL+a/yQ7p3zTgI58=";
 
   nativeBuildInputs = [
     gobject-introspection
@@ -42,11 +44,14 @@ mkXfceDerivation {
     libwnck
     xfconf
     tzdata
+    libxfce4windowing
+    gtk-layer-shell
   ];
 
   propagatedBuildInputs = [
     gtk3
     libxfce4util
+    libxfce4windowing
   ];
 
   patches = lib.optional isNixOS [ ./xfce4-panel-datadir.patch ];
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 5dc21338a72c..0aff15c7bd8f 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -39,6 +39,8 @@ makeScopeWithSplicing
 
       libxfce4util = callPackage ./core/libxfce4util { };
 
+      libxfce4windowing = callPackage ./core/libxfce4windowing { };
+
       thunar = callPackage ./core/thunar {
         thunarPlugins = [ ];
       };
