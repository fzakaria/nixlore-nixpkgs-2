From: "Samuel Eisenhandler" <sgeisenhandler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use expected version of openssl and patch the object file with the path to zlib
Date: Wed, 01 Mar 2023 22:58:24 +0000
Message-ID: <219074.patch.af36b545d6b9@nixpkgs.nixlore.dev>
In-Reply-To: <219074@nixpkgs.nixlore.dev>
References: <219074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219074/commits/af36b545d6b90fc7a1dc67acdc4542801f9285e5
X-GitHub-Login: sgeisenh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/replay-io/default.nix | 30 ++++++++++++++++----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index aafee56e2bd0..bd1fcf39a77f 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -1,14 +1,30 @@
-{ stdenv, lib, fetchurl, fetchFromGitHub, autoPatchelfHook, makeWrapper, libcxx
-, libX11, libXt, libXdamage, glib, gtk3, dbus-glib, openssl, nodejs, zlib
-, fetchzip }:
+{ stdenv
+, lib
+, fetchurl
+, fetchFromGitHub
+, autoPatchelfHook
+, makeWrapper
+, libcxx
+, libX11
+, libXt
+, libXdamage
+, glib
+, gtk3
+, dbus-glib
+, openssl_1_1
+, nodejs
+, zlib
+, fetchzip
+}:
 let metadata = lib.importJSON ./meta.json;
-in rec {
+in
+rec {
   replay-recordreplay = stdenv.mkDerivation rec {
     pname = "replay-recordreplay";
     version = builtins.head (builtins.match ".*/linux-recordreplay-(.*).tgz"
       metadata.recordreplay.url);
     nativeBuildInputs = [ autoPatchelfHook ];
-    buildInputs = [ stdenv.cc.cc.lib openssl zlib ];
+    buildInputs = [ stdenv.cc.cc.lib openssl_1_1 zlib ];
 
     src = (fetchzip metadata.recordreplay);
     dontBuild = true;
@@ -19,7 +35,9 @@ in rec {
     '';
     postFixup = ''
       patchelf --set-rpath "$(patchelf --print-rpath $out):${
-        lib.makeLibraryPath [ openssl ]
+        lib.makeLibraryPath [ openssl_1_1 ]
+      }:${
+        lib.makeLibraryPath [ zlib ]
       }" $out
     '';
     meta = with lib; {
