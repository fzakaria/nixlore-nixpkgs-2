From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] pulseview: fix hang at startup, pin boost >= 1.80
Date: Fri, 29 Sep 2023 07:29:03 +0000
Message-ID: <257991.patch.261abe8a44a7@nixpkgs.nixlore.dev>
In-Reply-To: <257991@nixpkgs.nixlore.dev>
References: <257991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257991/commits/261abe8a44a7e8392598d038d2e01f7b33cf26d0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulseview hangs after startup and causes high CPU load. It is caused by
a locale-dependent bug in boost, which is fixed in boost >= 1.80. The
nixpkgs master branch is not affected, because boost defaults to >=
1.80.

See https://bugs.archlinux.org/task/75476

The issue can be reproduced with

$ LANG=en_DK.UTF-8 pulseview

or

$ LANG=de_DE.UTF-8 pulseview
---
 pkgs/applications/science/electronics/pulseview/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
index 7472fa30e7ff..062ea61b3e71 100644
--- a/pkgs/applications/science/electronics/pulseview/default.nix
+++ b/pkgs/applications/science/electronics/pulseview/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, pkg-config, cmake, glib, boost, libsigrok
+{ lib, stdenv, fetchurl, fetchpatch, pkg-config, cmake, glib, boost180, libsigrok
 , libsigrokdecode, libserialport, libzip, udev, libusb1, libftdi1, glibmm
 , pcre, python3, qtsvg, qttools, wrapQtAppsHook, desktopToDarwinBundle
 }:
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
 
   buildInputs = [
-    glib boost libsigrok libsigrokdecode libserialport libzip libusb1 libftdi1 glibmm
+    glib boost180 libsigrok libsigrokdecode libserialport libzip libusb1 libftdi1 glibmm
     pcre python3
     qtsvg
   ] ++ lib.optional stdenv.isLinux udev;
