From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-headless: backport binutils-2.41 fix
Date: Tue, 01 Aug 2023 19:30:13 +0000
Message-ID: <246630.patch.768372b58e5f@nixpkgs.nixlore.dev>
In-Reply-To: <246630@nixpkgs.nixlore.dev>
References: <246630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246630/commits/768372b58e5f22413a2397ecb37ef7e68945fa8e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails against `binutils-2.41` as:

    ./libavcodec/x86/mathops.h: Assembler messages:
    ./libavcodec/x86/mathops.h:125: Error: operand type mismatch for `shr'
    CC     libavformat/framehash.o
    make: *** [ffbuild/common.mak:81: libavformat/rtpdec_h261.o] Error 1 shuffle=3456075312

This happens because `binutils` was made stricter not to accept negative
immediate values to `shl`: https://sourceware.org/PR30578

`ffmpeg` had to adapt and we are pulling upstream fix.
---
 pkgs/development/libraries/ffmpeg/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 6bfb29f338fe..2ac6ae7dd809 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -359,6 +359,12 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/814178f92647be2411516bbb82f48532373d2554";
         hash = "sha256-FQV9/PiarPXCm45ldtCsxGHjlrriL8DKpn1LaKJ8owI=";
       }
+      ++ [{
+        # Backport fix for binutils-2.41.
+        name = "binutils-2.41.patch";
+        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/effadce6c756247ea8bae32dc13bb3e6f464f0eb";
+        hash = "sha256-vlBUMJ1bORQHRNpuzc5iXsTWwS/CN5BmGIA8g7H7mJE=";
+      }]
     ));
 
   configurePlatforms = [];
