From: =?utf-8?q?Ho=C3=A0ng_Minh_Th=E1=BA=AFng?= <github@banphim.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrcpy: use ffmpeg-full instead of ffmpeg to avoid codec problems
Date: Tue, 10 Oct 2023 03:27:02 +0000
Message-ID: <260121.patch.ff4aeaaa99ce@nixpkgs.nixlore.dev>
In-Reply-To: <260121@nixpkgs.nixlore.dev>
References: <260121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260121/commits/ff4aeaaa99ce6fe1d5fd66d7ae7ae32bcfbdf486
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/scrcpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
index b43e6400c8dc..0f91a4ee64e0 100644
--- a/pkgs/misc/scrcpy/default.nix
+++ b/pkgs/misc/scrcpy/default.nix
@@ -10,7 +10,7 @@
 , installShellFiles
 
 , android-tools
-, ffmpeg
+, ffmpeg-full
 , libusb1
 , SDL2
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper meson ninja pkg-config installShellFiles ];
 
-  buildInputs = [ ffmpeg SDL2 libusb1 ];
+  buildInputs = [ ffmpeg-full SDL2 libusb1 ];
 
   # Manually install the server jar to prevent Meson from "fixing" it
   preConfigure = ''
