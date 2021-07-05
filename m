From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 05 Jul 2021 03:38:09 +0000
Message-ID: <129296.patch.1fb24406d7bb@nixpkgs.nixlore.dev>
In-Reply-To: <129296@nixpkgs.nixlore.dev>
References: <129296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129296/commits/1fb24406d7bba35e7a6121b43ad8ebcf4c22e657
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/usb-reset/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/usb-reset/default.nix b/pkgs/applications/misc/usb-reset/default.nix
index 61c8ab7b7488..db05eda0d41d 100644
--- a/pkgs/applications/misc/usb-reset/default.nix
+++ b/pkgs/applications/misc/usb-reset/default.nix
@@ -22,11 +22,13 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace /usr/include/libusb-1.0 \
-        ${libusb1.dev}/include/libusb-1.0
+      --replace /usr/include/libusb-1.0 ${libusb1.dev}/include/libusb-1.0
   '';
 
-  makeFlags = [ "DESTDIR=${placeholder "out"}" "prefix=" ];
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "prefix="
+  ];
 
   meta = with lib; {
     description = "Perform a bus reset on a USB device using its vendor and product ID";
