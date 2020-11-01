From: "xy2_" <me@xy2.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplescreenrecorder: use fetchFromGitHub
Date: Sun, 01 Nov 2020 16:34:40 +0000
Message-ID: <102362.patch.3c35b4b1ed00@nixpkgs.nixlore.dev>
In-Reply-To: <102362@nixpkgs.nixlore.dev>
References: <102362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102362/commits/3c35b4b1ed00fe2537a6b67754f4bfc1b8a36cfd
X-GitHub-Login: xy2i
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/simplescreenrecorder/default.nix            | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index c7abbb8f5e0b..13680853cf6f 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -1,14 +1,17 @@
 { stdenv, mkDerivation, fetchurl, alsaLib, ffmpeg_3, libjack2, libX11, libXext, libXinerama, qtx11extras
-, libXfixes, libGLU, libGL, pkgconfig, libpulseaudio, qtbase, cmake, ninja
+, libXfixes, libGLU, libGL, pkgconfig, libpulseaudio, qtbase, cmake, ninja, fetchFromGitHub
 }:
 
 mkDerivation rec {
   pname = "simplescreenrecorder";
   version = "0.4.2";
 
-  src = fetchurl {
-    url = "https://github.com/MaartenBaert/ssr/archive/${version}.tar.gz";
-    sha256 = "04953d45kgg86a7146iscmlwrkc9w9aiqgz4jgm05x63qxwlknm6";
+  src = fetchFromGitHub {
+    name = "simplescreenrecorder";
+    owner = "MaartenBaert";
+    repo = "ssr";
+    rev = "ed69cf51dfa5d17179244badb0f2652574219554";
+    sha256 = "1dzp5yzqlha65crzklx2qlan6ssw1diwzfpc4svd7gnr858q2292";
   };
 
   cmakeFlags = [ "-DWITH_QT5=TRUE" ];
