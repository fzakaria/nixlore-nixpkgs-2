From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grim: add wayland-scanner to nativeBuildInputs, fixes cross compilation
Date: Mon, 21 Nov 2022 07:23:52 +0000
Message-ID: <202152.patch.121ec42ea6fb@nixpkgs.nixlore.dev>
In-Reply-To: <202152@nixpkgs.nixlore.dev>
References: <202152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202152/commits/121ec42ea6fbad71768f5b83752ac261e8789491
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/grim/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/grim/default.nix b/pkgs/tools/graphics/grim/default.nix
index 861e2e170e06..a63d77a5aa29 100644
--- a/pkgs/tools/graphics/grim/default.nix
+++ b/pkgs/tools/graphics/grim/default.nix
@@ -1,4 +1,18 @@
-{ lib, stdenv, fetchFromSourcehut, fetchpatch, pixman, libpng, libjpeg, meson, ninja, wayland, pkg-config, scdoc, wayland-protocols }:
+{ lib
+, stdenv
+, fetchFromSourcehut
+, fetchpatch
+, pixman
+, libpng
+, libjpeg
+, meson
+, ninja
+, pkg-config
+, scdoc
+, wayland
+, wayland-protocols
+, wayland-scanner
+}:
 
 stdenv.mkDerivation rec {
   pname = "grim";
@@ -29,6 +43,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     scdoc
+    wayland-scanner
   ];
 
   buildInputs = [
