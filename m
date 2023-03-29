From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using both virtualisation.docker.rootless.enable and virtualisation.docker.enableNvidia fails
Date: Wed, 29 Mar 2023 15:24:01 +0000
Message-ID: <223538.c1488837392@nixpkgs.nixlore.dev>
In-Reply-To: <223538@nixpkgs.nixlore.dev>
References: <223538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223538#issuecomment-1488837392
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @GTrunSec, in the meantime I've simply replaced the `nixpkgs.url` with your branch.

For now I get the following error on `nixos-rebuild`:

```console
❯ sudo nixos-rebuild switch --flake .
building the system configuration...
error: builder for '/nix/store/6l13jzf4dxx6zr37wvzcvq52b0v1d338-nvidia-vaapi-driver-0.0.9.drv' failed with exit code 1;
       last 10 log lines:
       >   242 | #define LOG(...) logger(__FILE__, __func__, __LINE__, __VA_ARGS__);
       >       |                                                       ^~~~~~~~~~~
       > ../src/vabackend.c:2065:49: note: format string is defined here
       >  2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], ptr->objects[0].drm_format_modifier, ptr->layers[1].offset[0], ptr->layers[1].pitch[0], ptr->objects[1].drm_format_modifier);
       >       |                                               ~~^
       >       |                                                 |
       >       |                                                 long unsigned int
       >       |                                               %llx
       > cc1: some warnings being treated as errors
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/6l13jzf4dxx6zr37wvzcvq52b0v1d338-nvidia-vaapi-driver-0.0.9.drv'.
error: 1 dependencies of derivation '/nix/store/h24kqk3k47jg65g1jfyvhnc74jpgbprs-opengl-drivers-32bit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pn3ivf3zpcgjp1ikc9r1iy0fi3cfbq8k-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j8vncq9p9q68zlliqbssp1pxk2r221rz-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sxwv5rjnhvyfxag1v8ahjhvvp687npvh-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/krgmxnwmm2p0f1jphqr6v5zjnccjzd16-nixos-system-dante-23.05.20230326.c84d5fd.drv' failed to build
```

Here is the full log:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/nyynbrf5x3ng88i075b9gr4x920hjxk8-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/lib --libexecdir=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/libexec         --bindir=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/bin --sbindir=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/sbin         --includedir=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/include         --mandir=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/share/man --infodir=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/share/info         --localedir=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9  
[1mThe Meson build system[0m
Version: 1.0.0
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mnvidia-vaapi-driver[0m
Project version: [1m0.1[0m
C compiler for the host machine: [1mgcc[0m (gcc 12.2.0 "gcc (GCC) 12.2.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.40
Host machine cpu family: [1mx86[0m
Host machine cpu: [1mi686[0m
Library [1mm[0m found: [1;32mYES[0m
Library [1mdl[0m found: [1;32mYES[0m
Library [1mEGL[0m found: [1;32mYES[0m
Found pkg-config: [1m/nix/store/6kkwymandllg8d79pg08lvjky8kjl0kq-pkg-config-wrapper-0.29.2/bin/pkg-config[0m (0.29.2)
Run-time dependency [1mffnvcodec[0m found: [1;32mYES[0m [36m11.1.5.2[0m
Run-time dependency [1mlibva[0m found: [1;32mYES[0m [36m1.17.0[0m
Run-time dependency [1mlibdrm[0m found: [1;32mYES[0m [36m2.4.115[0m
Run-time dependency [1mthreads[0m found: [1;32mYES[0m
Run-time dependency [1mgstreamer-codecparsers-1.0[0m found: [1;32mYES[0m [36m1.20.3[0m
Compiler for C supports arguments -Wno-missing-field-initializers: [1;32mYES[0m 
Compiler for C supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C supports arguments -Werror=format: [1;32mYES[0m 
Compiler for C supports arguments -Werror=format-security: [1;32mYES[0m 
Compiler for C supports arguments -Werror=incompatible-pointer-types: [1;32mYES[0m 
Compiler for C supports arguments -Werror=init-self: [1;32mYES[0m 
Compiler for C supports arguments -Werror=int-conversion: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-declarations: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Werror=pointer-arith: [1;32mYES[0m 
Compiler for C supports arguments -Werror=undef: [1;32mYES[0m 
Compiler for C supports arguments -Werror=vla: [1;32mYES[0m 
Compiler for C supports arguments -Wsuggest-attribute=format: [1;32mYES[0m 
Compiler for C supports arguments -Wwrite-strings: [1;32mYES[0m 
Build targets in project: [1m1[0m

nvidia-vaapi-driver [36m0.1[0m

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/bin
    buildtype    : plain
    includedir   : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/include
    infodir      : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/share/info
    libdir       : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/lib
    libexecdir   : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/libexec
    localedir    : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/share/locale
    mandir       : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/share/man
    prefix       : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9
    sbindir      : /nix/store/dkqw4d1pyxickr7q2z971684516iqadq-nvidia-vaapi-driver-0.0.9/sbin
    wrap_mode    : nodownload

Found ninja-1.11.1 at /nix/store/i8xi32axva3ypc4cwx2zdqd9bn5kymfr-ninja-1.11.1/bin/ninja
meson: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j20
[1/16] Compiling C object nvidia_drv_video.so.p/src_list.c.o
[2/16] Compiling C object nvidia_drv_video.so.p/src_backend-common.c.o
[3/16] Compiling C object nvidia_drv_video.so.p/src_jpeg.c.o
[4/16] Compiling C object nvidia_drv_video.so.p/src_vp8.c.o
[5/16] Compiling C object nvidia_drv_video.so.p/src_h264.c.o
[6/16] Compiling C object nvidia_drv_video.so.p/src_mpeg2.c.o
[7/16] Compiling C object nvidia_drv_video.so.p/src_vc1.c.o
[8/16] Compiling C object nvidia_drv_video.so.p/src_mpeg4.c.o
[9/16] Compiling C object nvidia_drv_video.so.p/src_hevc.c.o
[10/16] Compiling C object nvidia_drv_video.so.p/src_direct_nv-driver.c.o
FAILED: nvidia_drv_video.so.p/src_direct_nv-driver.c.o 
gcc -Invidia_drv_video.so.p -I. -I.. -I../nvidia-include -I/nix/store/a3gf5s06c16qidwcng8m2f6ql6s1ib7y-nv-codec-headers-11.1.5.2/include -I/nix/store/x4204zca8957vmn46726azkfrm4dq891-libva-2.17.0-dev/include -I/nix/store/fp4b99n78fcz6vla46vqq540yn0ib5d8-libdrm-2.4.115-dev/include -I/nix/store/fp4b99n78fcz6vla46vqq540yn0ib5d8-libdrm-2.4.115-dev/include/libdrm -I/nix/store/j7cy4nkgpay2f4favk5mp0ikv2qh0913-gstreamer-1.20.3-dev/include/gstreamer-1.0 -I/nix/store/2cazidixih90p6qa7v9262ny1vvxjaly-glib-2.74.5-dev/include -I/nix/store/2cazidixih90p6qa7v9262ny1vvxjaly-glib-2.74.5-dev/include/glib-2.0 -I/nix/store/6y7y50nz3gd5wgxrlah5s9qxfvihqa8h-glib-2.74.5/lib/glib-2.0/include -I/nix/store/xqr2qfz84bg6f6i5hkd47ycinrqrjc12-gst-plugins-bad-1.20.3-dev/include/gstreamer-1.0 -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c11 -Wno-missing-field-initializers -Wno-unused-parameter -Werror=format -Werror=format-security -Werror=incompatible-pointer-types -Werror=init-self -Werror=int-conversion -Werror=missing-declarations -Werror=missing-prototypes -Werror=pointer-arith -Werror=undef -Werror=vla -Wsuggest-attribute=format -Wwrite-strings -fPIC -pthread -MD -MQ nvidia_drv_video.so.p/src_direct_nv-driver.c.o -MF nvidia_drv_video.so.p/src_direct_nv-driver.c.o.d -o nvidia_drv_video.so.p/src_direct_nv-driver.c.o -c ../src/direct/nv-driver.c
../src/direct/nv-driver.c: In function 'nv_alloc_object':
../src/direct/nv-driver.c:26:29: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast [-Werror=int-conversion]
   26 |         .pRightsRequested = NULL,
      |                             ^~~~
../src/direct/nv-driver.c:26:29: note: (near initialization for 'alloc.pRightsRequested')
../src/direct/nv-driver.c:27:24: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast [-Werror=int-conversion]
   27 |         .pAllocParms = params
      |                        ^~~~~~
../src/direct/nv-driver.c:27:24: note: (near initialization for 'alloc.pAllocParms')
../src/direct/nv-driver.c: In function 'nv_rm_control':
../src/direct/nv-driver.c:69:19: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast [-Werror=int-conversion]
   69 |         .params = params,
      |                   ^~~~~~
../src/direct/nv-driver.c:69:19: note: (near initialization for 'control.params')
../src/direct/nv-driver.c: In function 'nv_get_versions':
../src/direct/nv-driver.c:161:33: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cast [-Werror=int-conversion]
  161 |         .pDriverVersionBuffer = driverVersionBuffer,
      |                                 ^~~~~~~~~~~~~~~~~~~
../src/direct/nv-driver.c:161:33: note: (near initialization for 'params.pDriverVersionBuffer')
../src/direct/nv-driver.c:162:27: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cast [-Werror=int-conversion]
  162 |         .pVersionBuffer = versionBuffer,
      |                           ^~~~~~~~~~~~~
../src/direct/nv-driver.c:162:27: note: (near initialization for 'params.pVersionBuffer')
../src/direct/nv-driver.c:163:25: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cast [-Werror=int-conversion]
  163 |         .pTitleBuffer = titleBuffer
      |                         ^~~~~~~~~~~
../src/direct/nv-driver.c:163:25: note: (near initialization for 'params.pTitleBuffer')
../src/direct/nv-driver.c: In function 'alloc_image':
../src/direct/nv-driver.c:476:29: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  476 |         .nvkms_params_ptr = (uint64_t) &nvkmsParams,
      |                             ^
../src/direct/nv-driver.c: In function 'init_nvdriver':
../src/direct/nv-driver.c:285:5: warning: 'ver' may be used uninitialized [-Wmaybe-uninitialized]
  285 |     free(ver);
      |     ^~~~~~~~~
../src/direct/nv-driver.c:281:11: note: 'ver' was declared here
  281 |     char *ver;
      |           ^~~
cc1: some warnings being treated as errors
[11/16] Compiling C object nvidia_drv_video.so.p/src_av1.c.o
[12/16] Compiling C object nvidia_drv_video.so.p/src_vp9.c.o
[13/16] Compiling C object nvidia_drv_video.so.p/src_direct_direct-export-buf.c.o
[14/16] Compiling C object nvidia_drv_video.so.p/src_export-buf.c.o
In function 'findGPUIndexFromFd',
    inlined from 'egl_initExporter' at ../src/export-buf.c:224:5:
../src/export-buf.c:177:24: warning: 'drmDeviceIndex' may be used uninitialized [-Wmaybe-uninitialized]
  177 |                     if (foundDrmDeviceIndex != drmDeviceIndex) {
      |                        ^
../src/export-buf.c: In function 'egl_initExporter':
../src/export-buf.c:121:9: note: 'drmDeviceIndex' was declared here
  121 |     int drmDeviceIndex;
      |         ^~~~~~~~~~~~~~
[15/16] Compiling C object nvidia_drv_video.so.p/src_vabackend.c.o
FAILED: nvidia_drv_video.so.p/src_vabackend.c.o 
gcc -Invidia_drv_video.so.p -I. -I.. -I../nvidia-include -I/nix/store/a3gf5s06c16qidwcng8m2f6ql6s1ib7y-nv-codec-headers-11.1.5.2/include -I/nix/store/x4204zca8957vmn46726azkfrm4dq891-libva-2.17.0-dev/include -I/nix/store/fp4b99n78fcz6vla46vqq540yn0ib5d8-libdrm-2.4.115-dev/include -I/nix/store/fp4b99n78fcz6vla46vqq540yn0ib5d8-libdrm-2.4.115-dev/include/libdrm -I/nix/store/j7cy4nkgpay2f4favk5mp0ikv2qh0913-gstreamer-1.20.3-dev/include/gstreamer-1.0 -I/nix/store/2cazidixih90p6qa7v9262ny1vvxjaly-glib-2.74.5-dev/include -I/nix/store/2cazidixih90p6qa7v9262ny1vvxjaly-glib-2.74.5-dev/include/glib-2.0 -I/nix/store/6y7y50nz3gd5wgxrlah5s9qxfvihqa8h-glib-2.74.5/lib/glib-2.0/include -I/nix/store/xqr2qfz84bg6f6i5hkd47ycinrqrjc12-gst-plugins-bad-1.20.3-dev/include/gstreamer-1.0 -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c11 -Wno-missing-field-initializers -Wno-unused-parameter -Werror=format -Werror=format-security -Werror=incompatible-pointer-types -Werror=init-self -Werror=int-conversion -Werror=missing-declarations -Werror=missing-prototypes -Werror=pointer-arith -Werror=undef -Werror=vla -Wsuggest-attribute=format -Wwrite-strings -fPIC -pthread -MD -MQ nvidia_drv_video.so.p/src_vabackend.c.o -MF nvidia_drv_video.so.p/src_vabackend.c.o.d -o nvidia_drv_video.so.p/src_vabackend.c.o -c ../src/vabackend.c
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

Do you have any clue on what might cause this?
