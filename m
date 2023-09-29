From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] direwolf: nixpkgs-fmt
Date: Fri, 29 Sep 2023 16:21:54 +0000
Message-ID: <258056.patch.ba0d5f213bd3@nixpkgs.nixlore.dev>
In-Reply-To: <258056@nixpkgs.nixlore.dev>
References: <258056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258056/commits/ba0d5f213bd389c0d59398a0e53a2830d2f85261
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/direwolf/default.nix | 26 ++++++++++++++------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/radio/direwolf/default.nix b/pkgs/applications/radio/direwolf/default.nix
index d3c01aff7695..0cd513b2bb02 100644
--- a/pkgs/applications/radio/direwolf/default.nix
+++ b/pkgs/applications/radio/direwolf/default.nix
@@ -1,7 +1,15 @@
-{ lib, stdenv, fetchFromGitHub, cmake, alsa-lib, espeak, gpsd
-, hamlib, perl, python3, udev }:
-
-with lib;
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, alsa-lib
+, gpsd
+, hamlib
+, perl
+, python3
+, espeak
+, udev
+}:
 
 stdenv.mkDerivation rec {
   pname = "direwolf";
@@ -19,8 +27,12 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   buildInputs = [
-    espeak gpsd hamlib perl python3
-  ] ++ (optionals stdenv.isLinux [alsa-lib udev]);
+    espeak
+    gpsd
+    hamlib
+    perl
+    python3
+  ] ++ (lib.optionals stdenv.isLinux [ alsa-lib udev ]);
 
   postPatch = ''
     substituteInPlace conf/CMakeLists.txt \
@@ -41,7 +53,7 @@ stdenv.mkDerivation rec {
       --replace 'GPSD_API_MAJOR_VERSION > 11' 'GPSD_API_MAJOR_VERSION > 14'
   '';
 
-  meta = {
+  meta = with lib; {
     description = "A Soundcard Packet TNC, APRS Digipeater, IGate, APRStt gateway";
     homepage = "https://github.com/wb2osz/direwolf/";
     license = licenses.gpl2;
