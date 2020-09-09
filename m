From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCV videoio Darwin/Mac issue/discussion
Date: Wed, 09 Sep 2020 18:10:08 +0000
Message-ID: <97575.c689729508@nixpkgs.nixlore.dev>
In-Reply-To: <97575@nixpkgs.nixlore.dev>
References: <97575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97575#issuecomment-689729508
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was removed here 15 months ago: https://github.com/NixOS/nixpkgs/commit/9a0ced7e4502bfd5f835f3a18770fe72efd28e76

See this PR: https://github.com/NixOS/nixpkgs/pull/62752

due to apple removing most of QTkit in 10.12 https://github.com/opencv/opencv/issues/6913

Brew does not use this option. You can use an overlay or a nixpkgs checkout with this patch to build with videoio
```patch
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 9dcb9956838..e33ccf0fda7 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -258,7 +258,7 @@ stdenv.mkDerivation {
   ] ++ lib.optionals stdenv.isDarwin [
     "-DWITH_OPENCL=OFF"
     "-DWITH_LAPACK=OFF"
-    "-DBUILD_opencv_videoio=OFF"
+    "-DBUILD_opencv_videoio=ON"
   ] ++ lib.optionals enablePython [
     "-DOPENCV_SKIP_PYTHON_LOADER=ON"
   ];
```
The following will drop you into a nix-shell with the patched opencv, which you can use for testing. I'm not sure if it builds.
`nix-shell -I nixpkgs=/path/to/local/nixpkgs  -p opencv4`

FWIW, I get the following build failure which indicates the upstream issue might not be resolved, or we're missing some thing in our derivation.
```
  [ 69%] Building CXX object modules/videoio/CMakeFiles/opencv_videoio.dir/src/cap_avfoundation_mac.mm.o
  [ 69%] Building CXX object modules/text/CMakeFiles/opencv_text.dir/src/text_detectorCNN.cpp.o
  In file included from /tmp/nix-build-opencv-4.3.0.drv-0/source/modules/videoio/src/cap_avfoundation_mac.mm:49:
  In file included from /nix/store/1vjvq0a85blja2z9dnjylplrzn03zl5x-apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h:23:
  /nix/store/1vjvq0a85blja2z9dnjylplrzn03zl5x-apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h:17:9: fatal error: 'CoreMedia/CMTime.h' file not found
  #import <CoreMedia/CMTime.h>
          ^~~~~~~~~~~~~~~~~~~~
  1 error generated.
  make[2]: *** [modules/videoio/CMakeFiles/opencv_videoio.dir/build.make:200: modules/videoio/CMakeFiles/opencv_videoio.dir/src/cap_avfoundation_mac.mm.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:4541: modules/videoio/CMakeFiles/opencv_videoio.dir/all] Error 2
  make[1]: *** Waiting for unfinished jobs....
  [ 69%] Linking CXX shared library ../../lib/libopencv_text.dylib
  [ 69%] Built target opencv_text
```
