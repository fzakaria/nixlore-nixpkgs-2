From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defaultCrateOverrides: add more case
Date: Sat, 20 Aug 2022 11:59:50 +0000
Message-ID: <187591.patch.16214861da5f@nixpkgs.nixlore.dev>
In-Reply-To: <187591@nixpkgs.nixlore.dev>
References: <187591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187591/commits/16214861da5f922d6ec4d4075b63bd390fc7c80b
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/default-crate-overrides.nix          | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index f6383af44e82..69a33ffed705 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -28,6 +28,9 @@
 , rdkafka
 , udev
 , libevdev
+, alsaLib
+, libxkbcommon
+, shaderc
 , ...
 }:
 
@@ -35,6 +38,11 @@ let
   inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
 in
 {
+  alsa-sys = attrs: {
+    buildInputs = [ alsaLib ];
+    nativeBuildInputs = [ pkg-config ];
+  };
+
   cairo-rs = attrs: {
     buildInputs = [ cairo ];
   };
@@ -119,7 +127,7 @@ in
   libgit2-sys = attrs: {
     LIBGIT2_SYS_USE_PKG_CONFIG = true;
     nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ openssl zlib libgit2 ];
+    buildInputs = [ openssl zlib libgit2 libssh2 ];
   };
 
   libsqlite3-sys = attrs: {
@@ -219,6 +227,10 @@ in
     buildInputs = [ freetype ];
   };
 
+  shaderc-sys = attrs: {
+    SHADERC_LIB_DIR = "${shaderc.lib}/lib";
+  };
+
   thrussh-libsodium = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libsodium ];
@@ -227,4 +239,9 @@ in
   xcb = attrs: {
     buildInputs = [ python3 ];
   };
+
+  xkbcommon-sys = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ libxkbcommon ];
+  };
 }
