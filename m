From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubertooth: pkgconfig -> pkg-config
Date: Fri, 02 Apr 2021 15:05:33 +0000
Message-ID: <118330.patch.03a351da00dd@nixpkgs.nixlore.dev>
In-Reply-To: <118330@nixpkgs.nixlore.dev>
References: <118330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118330/commits/03a351da00dd9ae2093be0d1112a2a789de0ca5e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/ubertooth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/ubertooth/default.nix b/pkgs/applications/radio/ubertooth/default.nix
index 47ebb9a50c1d..2f6eed575b4d 100644
--- a/pkgs/applications/radio/ubertooth/default.nix
+++ b/pkgs/applications/radio/ubertooth/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, cmake, pkgconfig, libbtbb, libpcap , libusb1, bluez
+{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, libbtbb, libpcap , libusb1, bluez
 , udevGroup ? "ubertooth"
 }:
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "source/host";
 
-  nativeBuildInputs = [ cmake pkgconfig ];
+  nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [ libbtbb libpcap libusb1 bluez ];
 
   cmakeFlags = lib.optionals stdenv.isLinux [
