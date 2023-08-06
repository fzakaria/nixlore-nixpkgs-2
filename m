From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] asymptote: make the python modules imported by xasy available at runtime
Date: Sun, 06 Aug 2023 18:34:39 +0000
Message-ID: <247557.patch.798134997bd7@nixpkgs.nixlore.dev>
In-Reply-To: <247557@nixpkgs.nixlore.dev>
References: <247557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247557/commits/798134997bd797c9e903b4f8cb6892eb9c5449b3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 640d4e204d62b55fe37883cbabf2ccc6f4b86c0e)
---
 pkgs/tools/graphics/asymptote/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
index 9950d3c56f99..38edd3050e83 100644
--- a/pkgs/tools/graphics/asymptote/default.nix
+++ b/pkgs/tools/graphics/asymptote/default.nix
@@ -2,7 +2,7 @@
 , autoreconfHook, bison, glm, flex
 , freeglut, ghostscriptX, imagemagick, fftw
 , boehmgc, libGLU, libGL, mesa, ncurses, readline, gsl, libsigsegv
-, python3Packages
+, python3
 , zlib, perl, curl
 , texLive, texinfo
 , darwin
@@ -32,10 +32,8 @@ stdenv.mkDerivation rec {
     boehmgc ncurses readline gsl libsigsegv
     zlib perl curl
     texLive
-  ] ++ (with python3Packages; [
-    python
-    pyqt5
-  ]);
+    (python3.withPackages (ps: with ps; [ cson numpy pyqt5 ]))
+  ];
 
   propagatedBuildInputs = [
     glm
