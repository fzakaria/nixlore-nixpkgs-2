From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/80] Revert "libcamera: 0.0.1 -> 0.0.3"
Date: Tue, 10 Jan 2023 16:46:46 +0000
Message-ID: <210066.patch.681024d4bf4d@nixpkgs.nixlore.dev>
In-Reply-To: <210066@nixpkgs.nixlore.dev>
References: <210066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210066/commits/681024d4bf4dbe626cc1b5bd3e795d1247ebdd8c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 389e2645548d0242289e53db526bf8d27e049f9f.

The libcamera upgrade is incompatible with the pipewire 0.3.60.

```
g++ -Ispa/plugins/libcamera/libspa-libcamera.so.p -Ispa/plugins/libcamera -I../spa/plugins/libcamera -Ispa/include -I../spa/include -I/nix/store/p48bnpv5d4kb8giv8gng3cpd3cdlkj88-systemd-minimal-251.10-dev/include -I/nix/store/mca50785p1aa780c4c46h47f8c6356qx-libcamera-0.0.3/include/libcamera -I/nix/store/hvg7m930kyhrdksg5z5p9jijhmay7isq-libdrm-2.4.113-dev/include -I/nix/store/hvg7m930kyhrdksg5z5p9jijhmay7isq-libdrm-2.4.113-dev/include/libdrm -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -Wextra -Wpedantic -std=c++17 -fvisibility=hidden -fno-strict-aliasing -Werror=suggest-attribute=format -Wsign-compare -Wpointer-arith -Wformat -Wformat-security -Wimplicit-fallthrough -Wmissing-braces -Wtype-limits -Wvariadic-macros -Wmaybe-uninitialized -Wno-missing-field-initializers -Wno-unused-parameter -Wno-pedantic -Wdeprecated-declarations -Wunused-result -fPIC -pthread -MD -MQ spa/plugins/libcamera/libspa-libcamera.so.p/libcamera-source.cpp.o -MF spa/plugins/libcamera/libspa-libcamera.so.p/libcamera-source.cpp.o.d -o spa/plugins/libcamera/libspa-libcamera.so.p/libcamera-source.cpp.o -c ../spa/plugins/libcamera/libcamera-source.cpp
In file included from ../spa/plugins/libcamera/libcamera-source.cpp:205:
../spa/plugins/libcamera/libcamera-utils.cpp: In function 'void spa_libcamera_get_config({anonymous}::impl*)':
../spa/plugins/libcamera/libcamera-utils.cpp:77:18: error: 'VideoRecording' was not declared in this scope; did you mean 'libcamera::StreamRole::VideoRecording'?
   77 |  roles.push_back(VideoRecording);
      |                  ^~~~~~~~~~~~~~
      |                  libcamera::StreamRole::VideoRecording
In file included from /nix/store/mca50785p1aa780c4c46h47f8c6356qx-libcamera-0.0.3/include/libcamera/libcamera/camera.h:22,
                 from ../spa/plugins/libcamera/libcamera-source.cpp:55:
/nix/store/mca50785p1aa780c4c46h47f8c6356qx-libcamera-0.0.3/include/libcamera/libcamera/stream.h:68:2: note: 'libcamera::StreamRole::VideoRecording' declared here
   68 |  VideoRecording,
      |  ^~~~~~~~~~~~~~
[234/780] Compiling C++ object spa/plugins/aec/libspa-aec-webrtc.so.p/aec-webrtc.cpp.o
ninja: build stopped: subcommand failed.
```
---
 pkgs/development/libraries/libcamera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
index d03783f2fd90..ff7cd7a193e3 100644
--- a/pkgs/development/libraries/libcamera/default.nix
+++ b/pkgs/development/libraries/libcamera/default.nix
@@ -21,12 +21,12 @@
 
 stdenv.mkDerivation rec {
   pname = "libcamera";
-  version = "0.0.3";
+  version = "0.0.1";
 
   src = fetchgit {
     url = "https://git.libcamera.org/libcamera/libcamera.git";
     rev = "v${version}";
-    hash = "sha256-0/wvH07bJRKFwYnOARRJNzH8enIX3TNnWQnJdfpfvgE=";
+    hash = "sha256-u5FnfXBCjwSp8QBrH8KIkVGV32/9pff41ZWjWXOwuMI=";
   };
 
   postPatch = ''
