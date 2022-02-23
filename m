From: "SubhrajyotiSen" <SubhrajyotiSen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrcpy: 1.22 -> 1.23
Date: Wed, 23 Feb 2022 05:39:31 +0000
Message-ID: <161463.c1048464343@nixpkgs.nixlore.dev>
In-Reply-To: <161463@nixpkgs.nixlore.dev>
References: <161463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161463#issuecomment-1048464343
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msfjarvis I was unable to build this for `x86_64-darwin`

```
nix-build -A scrcpy
these derivations will be built:
  /nix/store/yzampq1bzq7dfj0g0m8bqv5gxwkdrdcz-scrcpy-1.23.drv
building '/nix/store/yzampq1bzq7dfj0g0m8bqv5gxwkdrdcz-scrcpy-1.23.drv'...
unpacking sources
unpacking source archive /nix/store/ad22snlbphpspxcv0p7xwws27wzp10bn-source
source root is source
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23/lib --libexecdir=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23/libexec         --bindir=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23/bin --sbindir=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23/sbin         --includedir=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23/include         --mandir=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23/share/man --infodir=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23/share/info         --localedir=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/h57mckvpzg378k0k3mpy9xyp5m5wcn50-scrcpy-1.23
The Meson build system
Version: 0.60.3
Source dir: /private/tmp/nix-build-scrcpy-1.23.drv-0/source
Build dir: /private/tmp/nix-build-scrcpy-1.23.drv-0/source/build
Build type: native build
Project name: scrcpy
Project version: 1.23
C compiler for the host machine: clang (clang 11.1.0 "clang version 11.1.0")
C linker for the host machine: clang ld64 530
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: /nix/store/k69qr6dr8hm6q1ma8f7fp5g2i9f9ipjc-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency libavformat found: YES 58.76.100
Run-time dependency libavcodec found: YES 58.134.100
Run-time dependency libavutil found: YES 56.70.100
Run-time dependency sdl2 found: YES 2.0.14
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libusb-1.0 found: NO (tried pkgconfig and framework)

app/meson.build:108:8: ERROR: Dependency "libusb-1.0" not found, tried pkgconfig and framework

A full log can be found at /private/tmp/nix-build-scrcpy-1.23.drv-0/source/build/meson-logs/meson-log.txt
builder for '/nix/store/yzampq1bzq7dfj0g0m8bqv5gxwkdrdcz-scrcpy-1.23.drv' failed with exit code 1
error: build of '/nix/store/yzampq1bzq7dfj0g0m8bqv5gxwkdrdcz-scrcpy-1.23.drv' failed
```

The following diff resolved it for me:
```
diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
index 07386e05aee..1a49d2d9e35 100644
--- a/pkgs/misc/scrcpy/default.nix
+++ b/pkgs/misc/scrcpy/default.nix
@@ -7,6 +7,7 @@
 , ffmpeg
 , libusb1
 , SDL2
+, cmake
 }:

 let
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
       --replace "SDL_RENDERER_ACCELERATED" "SDL_RENDERER_ACCELERATED || SDL_RENDERER_SOFTWARE"
   '';

-  nativeBuildInputs = [ makeWrapper meson ninja pkg-config ];
+  nativeBuildInputs = [ makeWrapper meson ninja pkg-config cmake libusb1 ];

   buildInputs = [ ffmpeg SDL2 ] ++ lib.optionals stdenv.isLinux [
     libusb1
```
