From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] pcmanfm: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:58 +0000
Message-ID: <179279.patch.e284d732bb83@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/e284d732bb834c598dc039981504e163b4e11dfb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/pcmanfm/default.nix         | 43 +++++++++++++++++++
 pkgs/applications/misc/pcmanfm/default.nix    | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/applications/file-managers/pcmanfm/default.nix
 delete mode 100644 pkgs/applications/misc/pcmanfm/default.nix

diff --git a/pkgs/applications/file-managers/pcmanfm/default.nix b/pkgs/applications/file-managers/pcmanfm/default.nix
new file mode 100644
index 000000000000..deb9a98a517c
--- /dev/null
+++ b/pkgs/applications/file-managers/pcmanfm/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchurl
+, glib
+, intltool
+, libfm
+, libX11
+, pango
+, pkg-config
+, wrapGAppsHook
+, gnome
+, withGtk3 ? true
+, gtk2
+, gtk3
+}:
+
+let
+  libfm' = libfm.override { inherit withGtk3; };
+  gtk = if withGtk3 then gtk3 else gtk2;
+  inherit (lib) optional;
+in
+stdenv.mkDerivation rec {
+  pname = "pcmanfm";
+  version = "1.3.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/pcmanfm/pcmanfm-${version}.tar.xz";
+    sha256 = "sha256-FMt7JHSTxMzmX7tZAmEeOtAKeocPvB5QrcUEKMUUDPc=";
+  };
+
+  buildInputs = [ glib gtk libfm' libX11 pango gnome.adwaita-icon-theme ];
+  nativeBuildInputs = [ pkg-config wrapGAppsHook intltool ];
+
+  configureFlags = optional withGtk3 "--with-gtk=3";
+
+  meta = with lib; {
+    homepage = "https://blog.lxde.org/category/pcmanfm/";
+    license = licenses.gpl2Plus;
+    description = "File manager with GTK interface";
+    maintainers = [ maintainers.ttuegel ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/misc/pcmanfm/default.nix b/pkgs/applications/misc/pcmanfm/default.nix
deleted file mode 100644
index deb9a98a517c..000000000000
--- a/pkgs/applications/misc/pcmanfm/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, glib
-, intltool
-, libfm
-, libX11
-, pango
-, pkg-config
-, wrapGAppsHook
-, gnome
-, withGtk3 ? true
-, gtk2
-, gtk3
-}:
-
-let
-  libfm' = libfm.override { inherit withGtk3; };
-  gtk = if withGtk3 then gtk3 else gtk2;
-  inherit (lib) optional;
-in
-stdenv.mkDerivation rec {
-  pname = "pcmanfm";
-  version = "1.3.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/pcmanfm/pcmanfm-${version}.tar.xz";
-    sha256 = "sha256-FMt7JHSTxMzmX7tZAmEeOtAKeocPvB5QrcUEKMUUDPc=";
-  };
-
-  buildInputs = [ glib gtk libfm' libX11 pango gnome.adwaita-icon-theme ];
-  nativeBuildInputs = [ pkg-config wrapGAppsHook intltool ];
-
-  configureFlags = optional withGtk3 "--with-gtk=3";
-
-  meta = with lib; {
-    homepage = "https://blog.lxde.org/category/pcmanfm/";
-    license = licenses.gpl2Plus;
-    description = "File manager with GTK interface";
-    maintainers = [ maintainers.ttuegel ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b0d208977d4..ac42af6f5719 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28706,7 +28706,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
 
-  pcmanfm = callPackage ../applications/misc/pcmanfm { };
+  pcmanfm = callPackage ../applications/file-managers/pcmanfm { };
 
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
