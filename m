From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] enhancements
Date: Thu, 05 Aug 2021 20:21:44 +0000
Message-ID: <132819.patch.1d78dd61d2c8@nixpkgs.nixlore.dev>
In-Reply-To: <132819@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819/commits/1d78dd61d2c84ebacba2f673803f7ea4695eac07
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/fragments/default.nix      | 19 ++++++++++++-------
 .../p2p/fragments/find_library.patch          |  9 ---------
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
index 6fcdf11a3f8a..1c7c22be9c75 100644
--- a/pkgs/applications/networking/p2p/fragments/default.nix
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchgit
+, fetchFromGitLab
 , meson
 , ninja
 , cmake
@@ -11,7 +11,7 @@
 , libevent
 , openssl
 , zlib
-, pkgconfig
+, pkg-config
 , libgee
 , curl
 , vala
@@ -19,17 +19,21 @@
 , python3
 , gtk3
 , libhandy
+, libutp
 , hicolor-icon-theme
 , libtransmission
 , libb64
-, wrapGAppsHook }:
+, wrapGAppsHook
+}:
 
 stdenv.mkDerivation rec {
   pname = "fragments";
   version = "1.5";
 
-  src = fetchgit {
-    url = "https://gitlab.gnome.org/World/Fragments";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = "Fragments";
     rev = version;
     fetchSubmodules = true;
     sha256 = "0x1kafhlgyi65l4w67c24r8mpvasg3q3c4wlgnjc9sxvp6ki7xbn";
@@ -43,7 +47,7 @@ stdenv.mkDerivation rec {
     libtool
     meson
     ninja
-    pkgconfig
+    pkg-config
     python3
     vala
     wrapGAppsHook
@@ -57,6 +61,7 @@ stdenv.mkDerivation rec {
     libevent
     libgee
     libhandy
+    libutp
     openssl
     zlib
     libtransmission
@@ -75,7 +80,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "An easy to use BitTorrent client which follows the GNOME HIG and includes well thought-out features";
     homepage = https://gitlab.gnome.org/World/Fragments;
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     platforms = platforms.linux;
     maintainers = with maintainers; [ onny ];
   };
diff --git a/pkgs/applications/networking/p2p/fragments/find_library.patch b/pkgs/applications/networking/p2p/fragments/find_library.patch
index bc707d097503..50d5d0a45463 100644
--- a/pkgs/applications/networking/p2p/fragments/find_library.patch
+++ b/pkgs/applications/networking/p2p/fragments/find_library.patch
@@ -1,14 +1,5 @@
 --- a/meson.build	2020-09-14 20:27:52.539520481 +0200
 +++ b/meson.build	2020-09-14 20:27:59.023657234 +0200
-@@ -21,7 +21,7 @@
- gio_dep = dependency('gio-2.0')
- gio_unix_dep = dependency('gio-unix-2.0')
- gtk_dep = dependency('gtk+-3.0', version : '>=3.20.10')
--handy_dep = dependency('libhandy-1')
-+#handy_dep = dependency('libglade-handy')
- transmission_lib = meson.get_compiler('c').find_library('transmission')
- transmission_vapi = meson.get_compiler('vala').find_library('transmission', dirs: vapi_dir)
- transmission_dep = declare_dependency(
 @@ -32,10 +32,10 @@
  				meson.get_compiler('c').find_library('dht'),
  				meson.get_compiler('c').find_library('natpmp'),
