From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rust/default-crate-overrides: sort and format
Date: Thu, 15 Jun 2023 19:46:26 +0000
Message-ID: <237967.patch.58cb3310228f@nixpkgs.nixlore.dev>
In-Reply-To: <237967@nixpkgs.nixlore.dev>
References: <237967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237967/commits/58cb3310228f863e2555b13ad19ed9f3244f2358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/default-crate-overrides.nix          | 66 +++++++++----------
 1 file changed, 32 insertions(+), 34 deletions(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index e4db2c8a0573..68e36e5cc38b 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -1,46 +1,45 @@
 { lib
 , stdenv
+, alsa-lib
 , atk
-, pkg-config
+, autoconf
+, automake
+, cairo
+, capnproto
+, clang
+, cmake
 , curl
 , darwin
-, libgit2
-, gtk3
-, libssh2
-, openssl
-, sqlite
-, zlib
 , dbus
 , dbus-glib
+, fontconfig
+, foundationdb
+, freetype
 , gdk-pixbuf
-, cairo
-, python3
-, libsodium
-, postgresql
+, glib
 , gmp
 , gobject-introspection
-, foundationdb
-, capnproto
-, nettle
+, graphene
+, gtk3
 , gtk4
-, clang
-, llvmPackages
+, libevdev
+, libgit2
+, libsodium
+, libssh2
+, libtool
 , linux-pam
+, llvmPackages
+, nettle
+, openssl
 , pango
-, cmake
-, glib
-, freetype
-, fontconfig
+, pkg-config
+, postgresql
+, protobuf
+, python3
 , rdkafka
+, sqlite
 , udev
-, libevdev
-, alsa-lib
-, graphene
-, protobuf
-, autoconf
-, automake
-, libtool
-, ...
+, zlib
 }:
 
 let
@@ -52,6 +51,11 @@ in
     buildInputs = [ alsa-lib ];
   };
 
+  atk-sys = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ atk ];
+  };
+
   cairo-rs = attrs: {
     buildInputs = [ cairo ];
   };
@@ -296,10 +300,4 @@ in
   xcb = attrs: {
     buildInputs = [ python3 ];
   };
-
-  atk-sys = attrs: {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ atk ];
-  };
-
 }
