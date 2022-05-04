From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] android-file-transfer: use mkDerivation new style recursion (#119942)
Date: Wed, 04 May 2022 14:49:27 +0000
Message-ID: <171540.patch.822630fceb1b@nixpkgs.nixlore.dev>
In-Reply-To: <171540@nixpkgs.nixlore.dev>
References: <171540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171540/commits/822630fceb1bc58385218254a70df090581d768d
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/android-file-transfer/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/filesystems/android-file-transfer/default.nix b/pkgs/tools/filesystems/android-file-transfer/default.nix
index b355b0eb6864..397e198acfb8 100644
--- a/pkgs/tools/filesystems/android-file-transfer/default.nix
+++ b/pkgs/tools/filesystems/android-file-transfer/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, mkDerivation
 , fetchFromGitHub
 , cmake
 , fuse
@@ -10,14 +9,14 @@
 , qttools
 , wrapQtAppsHook }:
 
-mkDerivation rec {
+stdenv.mkDerivation (final: {
   pname = "android-file-transfer";
   version = "4.2";
 
   src = fetchFromGitHub {
     owner = "whoozle";
     repo = "android-file-transfer-linux";
-    rev = "v${version}";
+    rev = "v${final.version}";
     sha256 = "125rq8ji83nw6chfw43i0h9c38hjqh1qjibb0gnf9wrigar9zc8b";
   };
 
@@ -38,4 +37,4 @@ mkDerivation rec {
     maintainers = [ maintainers.xaverdh ];
     platforms = platforms.unix;
   };
-}
+})
