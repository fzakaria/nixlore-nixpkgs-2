From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libusb-compat: remove patchelf from nativeBuildInputs as it is included in stdenv
Date: Wed, 07 Sep 2022 22:15:11 +0000
Message-ID: <190201.patch.184cf4317d30@nixpkgs.nixlore.dev>
In-Reply-To: <190201@nixpkgs.nixlore.dev>
References: <190201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190201/commits/184cf4317d30aeecc180da77cc322e1ad0bea0dc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libusb-compat/0.1.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libusb-compat/0.1.nix b/pkgs/development/libraries/libusb-compat/0.1.nix
index f977d72e7242..b9aa26c67a08 100644
--- a/pkgs/development/libraries/libusb-compat/0.1.nix
+++ b/pkgs/development/libraries/libusb-compat/0.1.nix
@@ -2,7 +2,6 @@
 , lib
 , fetchFromGitHub
 , autoreconfHook
-, patchelf
 , pkg-config
 , libusb1
 }:
@@ -14,10 +13,6 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ]; # get rid of propagating systemd closure
   outputBin = "dev";
 
-  nativeBuildInputs = [ autoreconfHook patchelf pkg-config ];
-
-  buildInputs = [ libusb1 ];
-
   src = fetchFromGitHub {
     owner = "libusb";
     repo = "libusb-compat-0.1";
@@ -27,6 +22,10 @@ stdenv.mkDerivation rec {
 
   patches = lib.optional stdenv.hostPlatform.isMusl ./fix-headers.patch;
 
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+
+  buildInputs = [ libusb1 ];
+
   # without this, libusb-compat is unable to find libusb1
   postFixup = ''
     find $out/lib -name \*.so\* -type f -exec \
