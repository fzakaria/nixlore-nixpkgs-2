From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-vaapi-driver: 0.0.8 -> 0.0.9
Date: Sat, 25 Mar 2023 18:33:22 +0000
Message-ID: <221978.c1483892437@nixpkgs.nixlore.dev>
In-Reply-To: <221978@nixpkgs.nixlore.dev>
References: <221978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221978#issuecomment-1483892437
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `staging-next` + `gnome`:

```
[15/16] Compiling C object nvidia_drv_video.so.p/src_vabackend.c.o
FAILED: nvidia_drv_video.so.p/src_vabackend.c.o 
gcc -Invidia_drv_video.so.p -I. -I.. -I../nvidia-include -I/nix/store/jva80ywpsdi9377n4gg0w1z1i9j7f78p-nv-codec-headers-11.1.5.2/include -I/nix/store/5n1hx0bc7djfvgbri3igrw2cgfxvp8zc-libva-2.17.0-dev/include -I/nix/store/97w0qch13m2zg5hivqrjjj3lcfpcngx1-libdrm-2.4.115-dev/include -I/nix/store/97w0qch13m2zg5hivqrjjj3lcfpcngx1-libdrm-2.4.115-dev/include/libdrm -I/nix/store/0pkm5f5cx59v1y9fgkjgqyk112niz3yk-gstreamer-1.20.3-dev/include/gstreamer-1.0 -I/nix/store/7d1jqhvwpnr13fv8364l2b8cgrxcsn6f-glib-2.76.1-dev/include -I/nix/store/7d1jqhvwpnr13fv8364l2b8cgrxcsn6f-glib-2.76.1-dev/include/glib-2.0 -I/nix/store/3ddnxizrk3j7m6l64bwiw0hgl4n5iq96-glib-2.76.1/lib/glib-2.0/include -I/nix/store/ajyck9f1a2624sc17w77hilabnwga15b-gst-plugins-bad-1.20.3-dev/include/gstreamer-1.0 -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c11 -Wno-missing-field-initializers -Wno-unused-parameter -Werror=format -Werror=format-security -Werror=incompatible-pointer-types -Werror=init-self -Werror=int-conversion -Werror=missing-declarations -Werror=missing-prototypes -Werror=pointer-arith -Werror=undef -Werror=vla -Wsuggest-attribute=format -Wwrite-strings -fPIC -pthread -MD -MQ nvidia_drv_video.so.p/src_vabackend.c.o -MF nvidia_drv_video.so.p/src_vabackend.c.o.d -o nvidia_drv_video.so.p/src_vabackend.c.o -c ../src/vabackend.c
In file included from ../src/vabackend.c:3:
../src/vabackend.c: In function 'resolveSurfaces':
../src/vabackend.c:418:13: error: format '%llX' expects argument of type 'long long unsigned int', but argument 6 has type 'CUdeviceptr' {aka 'unsigned int'} [-Werror=format=]
  418 |         LOG("Mapped surface %d to %llX (%d)", surface->pictureIdx, deviceMemory, pitch);
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                       ~~~~~~~~~~~~
      |                                                                    |
      |                                                                    CUdeviceptr {aka unsigned int}
../src/vabackend.h:242:55: note: in definition of macro 'LOG'
  242 | #define LOG(...) logger(__FILE__, __func__, __LINE__, __VA_ARGS__);
      |                                                       ^~~~~~~~~~~
../src/vabackend.c:418:38: note: format string is defined here
  418 |         LOG("Mapped surface %d to %llX (%d)", surface->pictureIdx, deviceMemory, pitch);
      |                                   ~~~^
      |                                      |
      |                                      long long unsigned int
      |                                   %X
../src/vabackend.c: In function 'nvExportSurfaceHandle':
../src/vabackend.c:2065:9: error: format '%lx' expects argument of type 'long unsigned int', but argument 9 has type 'uint64_t' {aka 'long long unsigned int'} [-Werror=format=]
 2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], ptr->objects[0].drm_format_modifier, ptr->layers[1].offset[0], ptr->layers[1].pitch[0], ptr->objects[1].drm_format_modifier);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                                                                |
      |                                                                                                                                                uint64_t {aka long long unsigned int}
../src/vabackend.h:242:55: note: in definition of macro 'LOG'
  242 | #define LOG(...) logger(__FILE__, __func__, __LINE__, __VA_ARGS__);
      |                                                       ^~~~~~~~~~~
../src/vabackend.c:2065:39: note: format string is defined here
 2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], ptr->objects[0].drm_format_modifier, ptr->layers[1].offset[0], ptr->layers[1].pitch[0], ptr->objects[1].drm_format_modifier);
      |                                     ~~^
      |                                       |
      |                                       long unsigned int
      |                                     %llx
../src/vabackend.c:2065:9: error: format '%lx' expects argument of type 'long unsigned int', but argument 12 has type 'uint64_t' {aka 'long long unsigned int'} [-Werror=format=]
 2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], ptr->objects[0].drm_format_modifier, ptr->layers[1].offset[0], ptr->layers[1].pitch[0], ptr->objects[1].drm_format_modifier);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                                                                                                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                                                                                                                                                        |
      |                                                                                                                                                                                                                                        uint64_t {aka long long unsigned int}
../src/vabackend.h:242:55: note: in definition of macro 'LOG'
  242 | #define LOG(...) logger(__FILE__, __func__, __LINE__, __VA_ARGS__);
      |                                                       ^~~~~~~~~~~
../src/vabackend.c:2065:49: note: format string is defined here
 2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], ptr->objects[0].drm_format_modifier, ptr->layers[1].offset[0], ptr->layers[1].pitch[0], ptr->objects[1].drm_format_modifier);
      |                                               ~~^
      |                                                 |
      |                                                 long unsigned int
      |                                               %llx
cc1: some warnings being treated as errors
ninja: build stopped: subcommand failed.
```

Workaround on my local checkout: Reverting fixes the build, probably adding a `-Wno-error` would too.
