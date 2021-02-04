From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libusb1: remove assert that breaks systemd = null deep override
Date: Thu, 04 Feb 2021 15:51:25 +0000
Message-ID: <111936.patch.2d287500972f@nixpkgs.nixlore.dev>
In-Reply-To: <111936@nixpkgs.nixlore.dev>
References: <111936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111936/commits/2d287500972f4bf1db8e5283b9cad9c2849432d5
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to 24bae16e716847b3474c463d9e39244e49f7a29a but for release-20.09
---
 pkgs/development/libraries/libusb1/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
index a3323c8e026b..b425440d1463 100644
--- a/pkgs/development/libraries/libusb1/default.nix
+++ b/pkgs/development/libraries/libusb1/default.nix
@@ -3,14 +3,12 @@
 , autoreconfHook
 , pkgconfig
 , enableSystemd ? stdenv.isLinux && !stdenv.hostPlatform.isMusl
-, systemd ? null
+, systemd
 , libobjc
 , IOKit
 , withStatic ? false
 }:
 
-assert enableSystemd -> systemd != null;
-
 stdenv.mkDerivation rec {
   pname = "libusb";
   version = "1.0.23";
