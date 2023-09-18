From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libremidi: refactor
Date: Mon, 18 Sep 2023 11:06:19 +0000
Message-ID: <255863.patch.4f204f0a5bea@nixpkgs.nixlore.dev>
In-Reply-To: <255863@nixpkgs.nixlore.dev>
References: <255863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255863/commits/4f204f0a5beae2d972d5cd79efcd6f8c92f201a3
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libremidi/default.nix           | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libremidi/default.nix b/pkgs/development/libraries/libremidi/default.nix
index d88ebeea3fb5..d180ae9d1eaa 100644
--- a/pkgs/development/libraries/libremidi/default.nix
+++ b/pkgs/development/libraries/libremidi/default.nix
@@ -1,12 +1,13 @@
-{ alsa-lib
+{ lib
+, stdenv
+, fetchFromGitHub
+
+, alsa-lib
 , cmake
 , CoreAudio
 , CoreFoundation
 , CoreMIDI
 , CoreServices
-, fetchFromGitHub
-, lib
-, stdenv
 }:
 
 stdenv.mkDerivation rec {
@@ -22,8 +23,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = lib.optional stdenv.isLinux alsa-lib
-    ++ lib.optionals stdenv.isDarwin [
+  buildInputs = lib.optionals stdenv.isLinux [
+    alsa-lib
+  ] ++ lib.optionals stdenv.isDarwin [
     CoreAudio
     CoreFoundation
     CoreMIDI
@@ -34,11 +36,11 @@ stdenv.mkDerivation rec {
     cp -r $src/include $out
   '';
 
-  meta = {
+  meta = with lib; {
     description = "A modern C++ MIDI real-time & file I/O library";
     homepage = "https://github.com/jcelerier/libremidi";
-    maintainers = [ lib.maintainers.paveloom ];
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.all;
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ paveloom ];
   };
 }
