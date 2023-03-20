From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniffnet: replace libGL with vulkan-loader
Date: Mon, 20 Mar 2023 13:21:17 +0000
Message-ID: <222191.patch.96c5fc940c78@nixpkgs.nixlore.dev>
In-Reply-To: <222191@nixpkgs.nixlore.dev>
References: <222191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222191/commits/96c5fc940c78a9fee1455249e341b37223cdeee6
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sniffnet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/sniffnet/default.nix b/pkgs/applications/networking/sniffnet/default.nix
index be02c13d6d6c..246dac24972b 100644
--- a/pkgs/applications/networking/sniffnet/default.nix
+++ b/pkgs/applications/networking/sniffnet/default.nix
@@ -7,7 +7,7 @@
 , alsa-lib
 , expat
 , fontconfig
-, libGL
+, vulkan-loader
 , xorg
 , darwin
 }:
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
     alsa-lib
     expat
     fontconfig
-    libGL
+    vulkan-loader
     xorg.libX11
     xorg.libXcursor
     xorg.libXi
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage rec {
 
   postFixup = lib.optionalString stdenv.isLinux ''
     patchelf $out/bin/sniffnet \
-      --add-rpath ${lib.makeLibraryPath [ libGL xorg.libX11 ]}
+      --add-rpath ${lib.makeLibraryPath [ vulkan-loader xorg.libX11 ]}
   '';
 
   meta = with lib; {
