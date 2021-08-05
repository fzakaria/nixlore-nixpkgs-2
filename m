From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] fragments: init at 1.5
Date: Thu, 05 Aug 2021 20:21:42 +0000
Message-ID: <132819.patch.b5a44d45f7f5@nixpkgs.nixlore.dev>
In-Reply-To: <132819@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819/commits/b5a44d45f7f5212721ed2f4e48c4484eadeebd40
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/fragments/default.nix      | 82 +++++++++++++++++++
 .../p2p/fragments/find_library.patch          | 26 ++++++
 .../p2p/fragments/find_library.patch_old      | 24 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 134 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/fragments/default.nix
 create mode 100644 pkgs/applications/networking/p2p/fragments/find_library.patch
 create mode 100644 pkgs/applications/networking/p2p/fragments/find_library.patch_old

diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
new file mode 100644
index 000000000000..6fcdf11a3f8a
--- /dev/null
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -0,0 +1,82 @@
+{ stdenv
+, lib
+, fetchgit
+, meson
+, ninja
+, cmake
+, desktop-file-utils
+, automake
+, autoconf
+, libtool
+, libevent
+, openssl
+, zlib
+, pkgconfig
+, libgee
+, curl
+, vala
+, glib
+, python3
+, gtk3
+, libhandy
+, hicolor-icon-theme
+, libtransmission
+, libb64
+, wrapGAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "fragments";
+  version = "1.5";
+
+  src = fetchgit {
+    url = "https://gitlab.gnome.org/World/Fragments";
+    rev = version;
+    fetchSubmodules = true;
+    sha256 = "0x1kafhlgyi65l4w67c24r8mpvasg3q3c4wlgnjc9sxvp6ki7xbn";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    cmake
+    desktop-file-utils
+    libtool
+    meson
+    ninja
+    pkgconfig
+    python3
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    curl
+    glib
+    gtk3
+    hicolor-icon-theme
+    libevent
+    libgee
+    libhandy
+    openssl
+    zlib
+    libtransmission
+    libb64
+  ];
+
+  patches = [ ./find_library.patch ];
+
+  postPatch = ''
+    chmod +x build-aux/*
+    patchShebangs build-aux
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  meta = with lib; {
+    description = "An easy to use BitTorrent client which follows the GNOME HIG and includes well thought-out features";
+    homepage = https://gitlab.gnome.org/World/Fragments;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/applications/networking/p2p/fragments/find_library.patch b/pkgs/applications/networking/p2p/fragments/find_library.patch
new file mode 100644
index 000000000000..bc707d097503
--- /dev/null
+++ b/pkgs/applications/networking/p2p/fragments/find_library.patch
@@ -0,0 +1,26 @@
+--- a/meson.build	2020-09-14 20:27:52.539520481 +0200
++++ b/meson.build	2020-09-14 20:27:59.023657234 +0200
+@@ -21,7 +21,7 @@
+ gio_dep = dependency('gio-2.0')
+ gio_unix_dep = dependency('gio-unix-2.0')
+ gtk_dep = dependency('gtk+-3.0', version : '>=3.20.10')
+-handy_dep = dependency('libhandy-1')
++#handy_dep = dependency('libglade-handy')
+ transmission_lib = meson.get_compiler('c').find_library('transmission')
+ transmission_vapi = meson.get_compiler('vala').find_library('transmission', dirs: vapi_dir)
+ transmission_dep = declare_dependency(
+@@ -32,10 +32,10 @@
+ 				meson.get_compiler('c').find_library('dht'),
+ 				meson.get_compiler('c').find_library('natpmp'),
+ 				meson.get_compiler('c').find_library('event'),
+-				meson.get_compiler('c').find_library('libcurl'),
+-				meson.get_compiler('c').find_library('libcrypto'),
+-				meson.get_compiler('c').find_library('libpthread'),
+-				meson.get_compiler('c').find_library('libz'),
++				meson.get_compiler('c').find_library('curl'),
++				meson.get_compiler('c').find_library('crypto'),
++				meson.get_compiler('c').find_library('pthread'),
++				meson.get_compiler('c').find_library('z'),
+ 				transmission_vapi,
+ 				transmission_lib
+ 			])
diff --git a/pkgs/applications/networking/p2p/fragments/find_library.patch_old b/pkgs/applications/networking/p2p/fragments/find_library.patch_old
new file mode 100644
index 000000000000..43b1f38c9a3e
--- /dev/null
+++ b/pkgs/applications/networking/p2p/fragments/find_library.patch_old
@@ -0,0 +1,24 @@
+diff --git a/submodules/meson.build b/submodules/meson.build
+index 53e73a2..c2132b8 100644
+--- a/submodules/meson.build
++++ b/submodules/meson.build
+@@ -5,12 +5,12 @@ dht_lib = meson.get_compiler('c').find_library('dht', dirs: join_paths (meson.so
+ natpmp_lib = meson.get_compiler('c').find_library('natpmp', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'third-party', 'natpmp', 'lib'))
+ event_lib = meson.get_compiler('c').find_library('event')
+ 
+-curl_lib = meson.get_compiler('c').find_library('libcurl')
+-crypto_lib = meson.get_compiler('c').find_library('libcrypto')
+-pthread_lib = meson.get_compiler('c').find_library('libpthread', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
+-zlib_lib = meson.get_compiler('c').find_library('libz', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
++curl_lib = meson.get_compiler('c').find_library('curl')
++crypto_lib = meson.get_compiler('c').find_library('crypto')
++pthread_lib = meson.get_compiler('c').find_library('pthread', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
++zlib_lib = meson.get_compiler('c').find_library('z')
+ 
+ transmission_include = include_directories('transmission/')
+-transmission_lib = meson.get_compiler('c').find_library('libtransmission', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
++transmission_lib = meson.get_compiler('c').find_library('transmission', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
+ transmission_vapi = meson.get_compiler('vala').find_library('transmission', dirs: vapi_dir)
+-transmission_dep = declare_dependency(include_directories: [transmission_include], dependencies: [pthread_lib, b64_lib, utp_lib, miniupnpc_lib, dht_lib, natpmp_lib, curl_lib, crypto_lib, event_lib, zlib_lib, transmission_vapi, transmission_lib])
+\ No newline at end of file
++transmission_dep = declare_dependency(include_directories: [transmission_include], dependencies: [pthread_lib, b64_lib, utp_lib, miniupnpc_lib, dht_lib, natpmp_lib, curl_lib, crypto_lib, event_lib, zlib_lib, transmission_vapi, transmission_lib])
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ebc57f1ce96c..c89921a3ae63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24168,6 +24168,8 @@ in
 
   fossil = callPackage ../applications/version-management/fossil { };
 
+  fragments = callPackage ../applications/networking/p2p/fragments { };
+
   freebayes = callPackage ../applications/science/biology/freebayes { };
 
   freewheeling = callPackage ../applications/audio/freewheeling { };
