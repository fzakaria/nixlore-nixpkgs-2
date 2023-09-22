From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_glibmm=5F2=5F68_=E2=86=92_glibmm=5F2=5F78?=
Date: Fri, 22 Sep 2023 02:51:24 +0000
Message-ID: <256606.patch.935477aea0ba@nixpkgs.nixlore.dev>
In-Reply-To: <256606@nixpkgs.nixlore.dev>
References: <256606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256606/commits/935477aea0baa108744305f6c1ee39e25117106b
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/default.nix     |  4 +-
 pkgs/development/libraries/atkmm/2.36.nix     |  4 +-
 pkgs/development/libraries/glibmm/2.68.nix    | 59 -------------------
 pkgs/development/libraries/glibmm/2.78.nix    | 59 +++++++++++++++++++
 pkgs/development/libraries/gtkmm/4.x.nix      |  4 +-
 pkgs/development/libraries/pangomm/2.48.nix   |  4 +-
 pkgs/tools/filesystems/eiciel/default.nix     |  4 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 8 files changed, 70 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibmm/2.68.nix
 create mode 100644 pkgs/development/libraries/glibmm/2.78.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 7a7835ede42c..b12360174639 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -30,7 +30,7 @@
 , range-v3
 , tl-expected
 , hunspell
-, glibmm_2_68
+, glibmm_2_78
 , webkitgtk_6_0
 , jemalloc
 , rnnoise
@@ -143,7 +143,7 @@ stdenv.mkDerivation rec {
     range-v3
     tl-expected
     hunspell
-    glibmm_2_68
+    glibmm_2_78
     webkitgtk_6_0
     jemalloc
     rnnoise
diff --git a/pkgs/development/libraries/atkmm/2.36.nix b/pkgs/development/libraries/atkmm/2.36.nix
index f03421619733..8c6c2f024a4e 100644
--- a/pkgs/development/libraries/atkmm/2.36.nix
+++ b/pkgs/development/libraries/atkmm/2.36.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, atk, glibmm_2_68, pkg-config, gnome, meson, ninja, python3 }:
+{ lib, stdenv, fetchurl, atk, glibmm_2_78, pkg-config, gnome, meson, ninja, python3 }:
 
 stdenv.mkDerivation rec {
   pname = "atkmm";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  propagatedBuildInputs = [ atk glibmm_2_68 ];
+  propagatedBuildInputs = [ atk glibmm_2_78 ];
 
   nativeBuildInputs = [ pkg-config meson ninja python3 ];
 
diff --git a/pkgs/development/libraries/glibmm/2.68.nix b/pkgs/development/libraries/glibmm/2.68.nix
deleted file mode 100644
index 32a82be402b4..000000000000
--- a/pkgs/development/libraries/glibmm/2.68.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, gnum4
-, glib
-, libsigcxx30
-, gnome
-, Cocoa
-, meson
-, ninja
-}:
-
-stdenv.mkDerivation rec {
-  pname = "glibmm";
-  version = "2.78.0";
-
-  outputs = [ "out" "dev" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-XS6HJWSZbwKgbYu6w2d+fDlK+LAN0VJq69R6+EKj71A=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    gnum4
-    glib # for glib-compile-schemas
-  ];
-
-  buildInputs = lib.optionals stdenv.isDarwin [
-    Cocoa
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    libsigcxx30
-  ];
-
-  doCheck = false; # fails. one test needs the net, another /etc/fstab
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "glibmm_2_78";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = with lib; {
-    description = "C++ interface to the GLib library";
-    homepage = "https://gtkmm.org/";
-    license = licenses.lgpl2Plus;
-    maintainers = teams.gnome.members ++ (with maintainers; [ raskin ]);
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/glibmm/2.78.nix b/pkgs/development/libraries/glibmm/2.78.nix
new file mode 100644
index 000000000000..32a82be402b4
--- /dev/null
+++ b/pkgs/development/libraries/glibmm/2.78.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, gnum4
+, glib
+, libsigcxx30
+, gnome
+, Cocoa
+, meson
+, ninja
+}:
+
+stdenv.mkDerivation rec {
+  pname = "glibmm";
+  version = "2.78.0";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-XS6HJWSZbwKgbYu6w2d+fDlK+LAN0VJq69R6+EKj71A=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    gnum4
+    glib # for glib-compile-schemas
+  ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    Cocoa
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    libsigcxx30
+  ];
+
+  doCheck = false; # fails. one test needs the net, another /etc/fstab
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = pname;
+      attrPath = "glibmm_2_78";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = with lib; {
+    description = "C++ interface to the GLib library";
+    homepage = "https://gtkmm.org/";
+    license = licenses.lgpl2Plus;
+    maintainers = teams.gnome.members ++ (with maintainers; [ raskin ]);
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/gtkmm/4.x.nix b/pkgs/development/libraries/gtkmm/4.x.nix
index c2c1f37dbfb0..01d3baaa5ca6 100644
--- a/pkgs/development/libraries/gtkmm/4.x.nix
+++ b/pkgs/development/libraries/gtkmm/4.x.nix
@@ -6,7 +6,7 @@
 , ninja
 , python3
 , gtk4
-, glibmm_2_68
+, glibmm_2_78
 , cairomm_1_16
 , pangomm_2_48
 , libepoxy
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    glibmm_2_68
+    glibmm_2_78
     gtk4
     cairomm_1_16
     pangomm_2_48
diff --git a/pkgs/development/libraries/pangomm/2.48.nix b/pkgs/development/libraries/pangomm/2.48.nix
index 52affe360f84..d94d0f39da8a 100644
--- a/pkgs/development/libraries/pangomm/2.48.nix
+++ b/pkgs/development/libraries/pangomm/2.48.nix
@@ -6,7 +6,7 @@
 , ninja
 , python3
 , pango
-, glibmm_2_68
+, glibmm_2_78
 , cairomm_1_16
 , gnome
 , ApplicationServices
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     pango
-    glibmm_2_68
+    glibmm_2_78
     cairomm_1_16
   ];
 
diff --git a/pkgs/tools/filesystems/eiciel/default.nix b/pkgs/tools/filesystems/eiciel/default.nix
index dff1700d73fc..096c7603f87c 100644
--- a/pkgs/tools/filesystems/eiciel/default.nix
+++ b/pkgs/tools/filesystems/eiciel/default.nix
@@ -3,7 +3,7 @@
 , stdenv
 , acl
 , gnome
-, glibmm_2_68
+, glibmm_2_78
 , gtkmm4
 , meson
 , ninja
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     acl
-    glibmm_2_68
+    glibmm_2_78
     gtkmm4
     gnome.nautilus
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fea6ccc4b10..098e3046bd36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21950,7 +21950,7 @@ with pkgs;
 
   glibmm = callPackage ../development/libraries/glibmm { };
 
-  glibmm_2_68 = callPackage ../development/libraries/glibmm/2.68.nix {
+  glibmm_2_78 = callPackage ../development/libraries/glibmm/2.78.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
