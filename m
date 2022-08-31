From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-powder-toy: 96.2.350 -> unstable-2022-08-30
Date: Wed, 31 Aug 2022 10:23:35 +0000
Message-ID: <189098.patch.21c652e60dae@nixpkgs.nixlore.dev>
In-Reply-To: <189098@nixpkgs.nixlore.dev>
References: <189098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189098/commits/21c652e60dae7c1c70211005ab43ffe064a5e143
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-powder-toy/default.nix | 28 +++++++++++++++++++--------
 pkgs/top-level/all-packages.nix       |  1 +
 2 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index 6b739c8049d5..41fb91812539 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -1,20 +1,34 @@
-{ lib, stdenv, fetchFromGitHub, meson, luajit, ninja, pkg-config
-, python3, SDL2, lua, fftwFloat, zlib, bzip2, curl, darwin }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, python3
+, SDL2
+, bzip2
+, curl
+, fftwFloat
+, lua
+, luajit
+, zlib
+, Cocoa }:
 
 stdenv.mkDerivation rec {
   pname = "the-powder-toy";
-  version = "96.2.350";
+  version = "unstable-2022-08-30";
 
   src = fetchFromGitHub {
     owner = "The-Powder-Toy";
     repo = "The-Powder-Toy";
-    rev = "v${version}";
-    sha256 = "sha256-OAy/Hd2UksNiIfTdpA+u9NzIq1pfe8RYG3slI4/LNnM=";
+    rev = "9e712eba080e194fc162b475f58aaed8f4ea008e";
+    sha256 = "sha256-44xUfif1E+T9jzixWgnBxOWmzPPuVZy7rf62ig/CczA=";
   };
 
   nativeBuildInputs = [ meson ninja pkg-config python3 ];
 
-  buildInputs = [ luajit SDL2 lua fftwFloat zlib bzip2 curl ];
+  buildInputs = [ SDL2 bzip2 curl fftwFloat lua luajit zlib ]
+  ++ lib.optionals stdenv.isDarwin [ Cocoa ];
 
   installPhase = ''
     install -Dm 755 powder $out/bin/powder
@@ -24,8 +38,6 @@ stdenv.mkDerivation rec {
     mv ../resources $out/share
   '';
 
-  propagatedBuildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
-
   meta = with lib; {
     description = "A free 2D physics sandbox game";
     homepage = "http://powdertoy.co.uk/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4cae6b563a2..51a38f5a4dd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33525,6 +33525,7 @@ with pkgs;
 
   the-powder-toy = callPackage ../games/the-powder-toy {
     lua = lua5_1;
+    inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
   tbe = libsForQt5.callPackage ../games/the-butterfly-effect { };
