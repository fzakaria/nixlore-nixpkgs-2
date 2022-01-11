From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] raspberrypi-fw: use fetchurl to avoid darwin issue
Date: Tue, 11 Jan 2022 02:34:59 +0000
Message-ID: <154389.patch.a8a8c288dc75@nixpkgs.nixlore.dev>
In-Reply-To: <154389@nixpkgs.nixlore.dev>
References: <154389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154389/commits/a8a8c288dc75343b55d57eb9cdbec5d820c4fb6d
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/raspberrypi/default.nix    | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
index 21120b0f104b..0d277554f3a3 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
@@ -1,22 +1,26 @@
-{ lib, stdenvNoCC, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchurl, unzip }:
 
-stdenvNoCC.mkDerivation rec {
+let
+  rev = "cfdbadea5f74c16b7ed5d3b4866092a054e3c3bf";
+in stdenvNoCC.mkDerivation rec {
   # NOTE: this should be updated with linux_rpi
   pname = "raspberrypi-firmware";
   # not a versioned tag, but this is what the "stable"
   # branch points to, as of 2022-01-10
   version = "20220106";
 
-  src = fetchFromGitHub {
-    owner = "raspberrypi";
-    repo = "firmware";
-    rev = "cfdbadea5f74c16b7ed5d3b4866092a054e3c3bf";
-    sha256 = "sha256-l7qyeCz4BzHLz+LMm4irCZU5j/khkW87S2Q2263e44Y=";
+  src = fetchurl {
+    url = "https://github.com/raspberrypi/firmware/archive/${rev}.zip";
+    sha256 = "sha256-llRztlI2bokCosyEJOrmH+NLl/f2H+01/+xNBcxqXn0=";
+    postFetch = "true";
   };
 
+  nativeBuildInputs = [ unzip ];
+
   installPhase = ''
-    mkdir -p $out/share/raspberrypi/boot
-    cp -R boot/* $out/share/raspberrypi/boot
+    mkdir -p $out/share/raspberrypi/
+    unzip "$src"
+    mv "firmware-${rev}/boot" "$out/share/raspberrypi/"
   '';
 
   dontConfigure = true;
