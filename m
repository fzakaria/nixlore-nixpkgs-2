From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwsafe: extend to Darwin platform
Date: Tue, 08 Feb 2022 23:11:09 +0000
Message-ID: <158727.patch.228f5c9de5bc@nixpkgs.nixlore.dev>
In-Reply-To: <158727@nixpkgs.nixlore.dev>
References: <158727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158727/commits/228f5c9de5bc4cacbd43d34c01ad0978ebfc7d89
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #109957
---
 pkgs/applications/misc/pwsafe/default.nix | 59 +++++++++++++++++++----
 pkgs/top-level/all-packages.nix           |  4 +-
 2 files changed, 52 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/pwsafe/default.nix b/pkgs/applications/misc/pwsafe/default.nix
index fb12bcad3441..97bedc02e669 100644
--- a/pkgs/applications/misc/pwsafe/default.nix
+++ b/pkgs/applications/misc/pwsafe/default.nix
@@ -1,8 +1,28 @@
-{ lib, stdenv, fetchFromGitHub
-, cmake, pkg-config, zip, gettext, perl
-, wxGTK30, libXext, libXi, libXt, libXtst, xercesc
-, qrencode, libuuid, libyubikey, yubikey-personalization
-, curl, openssl, file
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, gettext
+, perl
+, pkg-config
+, zip
+, ApplicationServices
+, AVFoundation
+, Carbon
+, curl
+, file
+, libXext
+, libXi
+, libXt
+, libXtst
+, libuuid
+, libyubikey
+, qrencode
+, openssl
+, wxGTK30
+, wxmac
+, xercesc
+, yubikey-personalization
 }:
 
 stdenv.mkDerivation rec {
@@ -18,13 +38,32 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    cmake gettext perl pkg-config zip
+    cmake
+    gettext
+    perl
+    pkg-config
+    zip
   ];
+
   buildInputs = [
-    libXext libXi libXt libXtst wxGTK30
-    curl qrencode libuuid openssl xercesc
-    libyubikey yubikey-personalization
+    curl
     file
+    libXext
+    libXi
+    libXt
+    libXtst
+    libuuid
+    libyubikey
+    qrencode
+    openssl
+    xercesc
+    yubikey-personalization
+  ] ++ lib.optionals (!stdenv.isDarwin) [ wxGTK30 ]
+    ++ lib.optionals (stdenv.isDarwin) [
+      ApplicationServices
+      AVFoundation
+      Carbon
+      wxmac
   ];
 
   cmakeFlags = [
@@ -64,7 +103,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://pwsafe.org/";
     maintainers = with maintainers; [ c0bw3b pjones ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.artistic2;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 497dfe97365b..c60cb4d4a38e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8180,7 +8180,9 @@ with pkgs;
 
   pulsemixer = callPackage ../tools/audio/pulsemixer { };
 
-  pwsafe = callPackage ../applications/misc/pwsafe { };
+  pwsafe = callPackage ../applications/misc/pwsafe {
+    inherit (darwin.apple_sdk.frameworks) ApplicationServices AVFoundation Carbon;
+  };
 
   neil = callPackage ../development/tools/neil { };
 
