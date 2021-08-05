From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] cleanup unused dependencies
Date: Thu, 05 Aug 2021 20:21:49 +0000
Message-ID: <132819.patch.667abc6bdfbb@nixpkgs.nixlore.dev>
In-Reply-To: <132819@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819/commits/667abc6bdfbbd01a46e3d595378a1178b2f530bf
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/fragments/default.nix      | 16 ++++++++--
 .../p2p/fragments/find_library.patch          | 17 -----------
 pkgs/development/libraries/dht/default.nix    | 29 ------------------
 pkgs/development/libraries/libutp/default.nix | 30 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 5 files changed, 13 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/fragments/find_library.patch
 delete mode 100644 pkgs/development/libraries/dht/default.nix
 delete mode 100644 pkgs/development/libraries/libutp/default.nix

diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
index d05182e9329e..d6f9476b6b1a 100644
--- a/pkgs/applications/networking/p2p/fragments/default.nix
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -5,6 +5,7 @@
 , meson
 , cmake
 , desktop-file-utils
+, ninja
 , automake
 , autoconf
 , libtool
@@ -29,6 +30,7 @@
 , libadwaita
 , git
 , cargo
+, gettext
 , rustc
 , hicolor-icon-theme
 , libtransmission
@@ -49,7 +51,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "01i86mff3znblf6sw62wvm2z8nyr47bbg8pzw2h9aqyvrpgz7c3b";
   };
 
-  cargoSha256 = "16sxyrk89lqglkkjkh655s2303cvg4p0ym3z8bjs04xy9nmvzy0w";
+  cargoSha256 = "0s8vmyf3fqwz4nyqxs0l9q2g20pqhbzi7vfzp8z8xncsva0jsn5k";
 
   nativeBuildInputs = [
     autoconf
@@ -62,11 +64,14 @@ rustPlatform.buildRustPackage rec {
     python3
     vala
     wrapGAppsHook
+    gettext
+    glib
+    ninja
   ];
 
   buildInputs = [
+    meson
     curl
-    glib
     gtk3
     hicolor-icon-theme
     libevent
@@ -89,7 +94,12 @@ rustPlatform.buildRustPackage rec {
     cargo
   ];
 
-  #patches = [ ./find_library.patch ];
+  # Don't use buildRustPackage phases, only use it for rust deps setup
+  configurePhase = null;
+  buildPhase = null;
+  doCheck = true;
+  checkPhase = null;
+  installPhase = null;
 
   postPatch = ''
     chmod +x build-aux/*
diff --git a/pkgs/applications/networking/p2p/fragments/find_library.patch b/pkgs/applications/networking/p2p/fragments/find_library.patch
deleted file mode 100644
index 82d4e6ca9a31..000000000000
--- a/pkgs/applications/networking/p2p/fragments/find_library.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/meson.build	2020-09-14 20:27:52.539520481 +0200
-+++ b/meson.build	2020-09-14 20:27:59.023657234 +0200
-@@ -32,11 +32,11 @@
- 				meson.get_compiler('c').find_library('dht'),
- 				meson.get_compiler('c').find_library('natpmp'),
- 				meson.get_compiler('c').find_library('event'),
--				meson.get_compiler('c').find_library('libcurl'),
--				meson.get_compiler('c').find_library('libcrypto'),
--				meson.get_compiler('c').find_library('libpthread'),
--				meson.get_compiler('c').find_library('libz'),
-+				meson.get_compiler('c').find_library('curl'),
-+				meson.get_compiler('c').find_library('crypto'),
-+				meson.get_compiler('c').find_library('pthread'),
-+				meson.get_compiler('c').find_library('z'),
- 				transmission_vapi,
- 				transmission_lib
- 			])
diff --git a/pkgs/development/libraries/dht/default.nix b/pkgs/development/libraries/dht/default.nix
deleted file mode 100644
index c3edd457c202..000000000000
--- a/pkgs/development/libraries/dht/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, stdenv
-, cmake
-, fetchFromGitHub
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dht";
-  version = "unstable-2020-12-27";
-
-  src = fetchFromGitHub {
-    owner = "transmission";
-    repo = pname;
-    rev = "80024e5be80a301a84cbd735744790147f8b67f4";
-    sha256 = "1yjhkp13bwchl1b8ppqsrn1hs1jr2yry9sgppvl4c6k9sqmqrci3";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  meta = with lib; {
-    description = " BitTorrent DHT library ";
-    homepage = "https://github.com/transmission/dht";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.onny ];
-  };
-}
diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
deleted file mode 100644
index 25cae35dd2c5..000000000000
--- a/pkgs/development/libraries/libutp/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libutp";
-  version = "unstable-2018-05-15";
-
-  src = fetchFromGitHub {
-    owner = "bittorrent";
-    repo = pname;
-    rev = "2b364cbb0650bdab64a5de2abb4518f9f228ec44";
-    sha256 = "0yaiqksimnhwh14kmsq4kcyq6662b4ask36ni6p5n14dbyq1h2s6";
-  };
-
-  installPhase = ''
-    mkdir -p $out/lib $out/include/libutp
-    cp libutp.a libutp.so $out/lib/
-    cp *.h $out/include/libutp/
-  '';
-
-  meta = with lib; {
-    description = "uTorrent Transport Protocol library";
-    homepage = "https://github.com/bittorrent/libutp";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.onny ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 683e627d925c..c89921a3ae63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15134,8 +15134,6 @@ in
 
   dhex = callPackage ../applications/editors/dhex { };
 
-  dht = callPackage ../development/libraries/dht { };
-
   double-conversion = callPackage ../development/libraries/double-conversion { };
 
   dclib = callPackage ../development/libraries/dclib { };
@@ -17393,8 +17391,6 @@ in
 
   libutempter = callPackage ../development/libraries/libutempter { };
 
-  libutp = callPackage ../development/libraries/libutp { };
-
   libuldaq = callPackage ../development/libraries/libuldaq { };
 
   libunwind =
