From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidapi: drop cross conditional on gnum4
Date: Thu, 31 Dec 2020 12:51:30 +0000
Message-ID: <108044.patch.47e1583cdb9d@nixpkgs.nixlore.dev>
In-Reply-To: <108044@nixpkgs.nixlore.dev>
References: <108044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108044/commits/47e1583cdb9d4e4f1df1ec06a1183ac00d0e2037
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f6514239ee9b0739a6e884ba28e9302c0102f8c0 only added this in the cross
case to avoid another mass rebuild, but there's no reason to not clean
this up during the next staging cycle.
---
 pkgs/development/libraries/hidapi/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/hidapi/default.nix b/pkgs/development/libraries/hidapi/default.nix
index 80f7aa150c43..7a2eb696bbf8 100644
--- a/pkgs/development/libraries/hidapi/default.nix
+++ b/pkgs/development/libraries/hidapi/default.nix
@@ -1,4 +1,9 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, udev, libusb1
+{ stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, udev
+, libusb1
 , darwin
 , gnum4
 }:
@@ -16,14 +21,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
-    pkgconfig
-  ] ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    # Could be added always, but added conditionally here to avoid large rebuild
     gnum4
+    pkg-config
   ];
 
-  buildInputs = [ ]
-    ++ stdenv.lib.optionals stdenv.isLinux [ libusb1 udev ];
+  buildInputs = stdenv.lib.optionals stdenv.isLinux [ libusb1 udev ];
 
   enableParallelBuilding = true;
 
