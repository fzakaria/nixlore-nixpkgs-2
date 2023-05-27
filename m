From: "Isabelle" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ffmpeg: 4.4.2 -> 4.4.3
Date: Sat, 27 May 2023 20:06:36 +0000
Message-ID: <234490.patch.e634295ef9ee@nixpkgs.nixlore.dev>
In-Reply-To: <234490@nixpkgs.nixlore.dev>
References: <234490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234490/commits/e634295ef9ee91bc131bc55f2f5ce4fff2e63a43
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FFmpeg/FFmpeg/blob/n4.4.3/Changelog
(cherry picked from commit 7180c66687dd21546d904f916234e1f70f1c3590)
---
 pkgs/development/libraries/ffmpeg/4.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
index e37e90d553a3..ac88df930768 100644
--- a/pkgs/development/libraries/ffmpeg/4.nix
+++ b/pkgs/development/libraries/ffmpeg/4.nix
@@ -1,15 +1,8 @@
-{ callPackage, fetchpatch, ... }@args:
+{ callPackage, ... }@args:
 
 callPackage ./generic.nix (rec {
-  version = "4.4.2";
+  version = "4.4.3";
   branch = version;
-  sha256 = "sha256-+YpIJSDEdQdSGpB5FNqp77wThOBZG1r8PaGKqJfeKUg=";
+  sha256 = "sha256-M7jC281TD+HbVxBBU0Vgm0yiJ70NoeOpMy27DxH9Jzo=";
 
-  patches = [
-    # SDL2 recently changed their versioning
-    (fetchpatch {
-      url = "https://git.videolan.org/?p=ffmpeg.git;a=patch;h=e5163b1d34381a3319214a902ef1df923dd2eeba";
-      hash = "sha256-nLhP2+34cj5EgpnUrePZp60nYAxmbhZAEDfay4pBVk0=";
-    })
-  ];
 } // args)
