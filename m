From: "dunk1452" <dunk1452@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-vaapi-driver
Date: Tue, 28 Mar 2023 07:43:47 +0000
Message-ID: <223520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223520
X-GitHub-Login: dunk1452
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nvidia-vaapi-driver from nixos-unstable

### Build log
```
nix log /nix/store/2dr1wb7s6wbz3hm1zpr5xb00plp6fpg5-nvidia-vaapi-driver-0.0.9.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/nyynbrf5x3ng88i075b9gr4x920hjxk8-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/lib --libexecdir=/ni>
The Meson build system
Version: 1.0.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: nvidia-vaapi-driver
Project version: 0.1
C compiler for the host machine: gcc (gcc 12.2.0 "gcc (GCC) 12.2.0")
C linker for the host machine: gcc ld.bfd 2.40
Host machine cpu family: x86
Host machine cpu: i686
Library m found: YES
Library dl found: YES
Library EGL found: YES
Found pkg-config: /nix/store/cclk9a5z0h3j9fwgzyl0ar69ragkr1fs-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency ffnvcodec found: YES 11.1.5.2
Run-time dependency libva found: YES 1.17.0
Run-time dependency libdrm found: YES 2.4.115
Run-time dependency threads found: YES
Run-time dependency gstreamer-codecparsers-1.0 found: YES 1.20.3
Compiler for C supports arguments -Wno-missing-field-initializers: YES
Compiler for C supports arguments -Wno-unused-parameter: YES
Compiler for C supports arguments -Werror=format: YES
Compiler for C supports arguments -Werror=format-security: YES
Compiler for C supports arguments -Werror=incompatible-pointer-types: YES
Compiler for C supports arguments -Werror=init-self: YES
Compiler for C supports arguments -Werror=int-conversion: YES
Compiler for C supports arguments -Werror=missing-declarations: YES
Compiler for C supports arguments -Werror=missing-prototypes: YES
Compiler for C supports arguments -Werror=pointer-arith: YES
Compiler for C supports arguments -Werror=undef: YES
Compiler for C supports arguments -Werror=vla: YES
Compiler for C supports arguments -Wsuggest-attribute=format: YES
Compiler for C supports arguments -Wwrite-strings: YES
Build targets in project: 1

nvidia-vaapi-driver 0.1

  User defined options
    auto_features: enabled
    bindir       : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/bin
    buildtype    : plain
    includedir   : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/include
    infodir      : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/share/info
    libdir       : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/lib
    libexecdir   : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/libexec
    localedir    : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/share/locale
    mandir       : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/share/man
    prefix       : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9
    sbindir      : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/sbin
    wrap_mode    : nodownload

Found ninja-1.11.1 at /nix/store/dbk7j5qliwhgdnp2d2qvy5y7fsmlxvxk-ninja-1.11.1/bin/ninja
meson: enabled parallel building
meson: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j16
[1/16] Compiling C object nvidia_drv_video.so.p/src_backend-common.c.o
[2/16] Compiling C object nvidia_drv_video.so.p/src_list.c.o
[3/16] Compiling C object nvidia_drv_video.so.p/src_jpeg.c.o
[4/16] Compiling C object nvidia_drv_video.so.p/src_mpeg2.c.o
[5/16] Compiling C object nvidia_drv_video.so.p/src_vp8.c.o
[6/16] Compiling C object nvidia_drv_video.so.p/src_vc1.c.o
[7/16] Compiling C object nvidia_drv_video.so.p/src_h264.c.o
[8/16] Compiling C object nvidia_drv_video.so.p/src_mpeg4.c.o
[9/16] Compiling C object nvidia_drv_video.so.p/src_direct_nv-driver.c.o
FAILED: nvidia_drv_video.so.p/src_direct_nv-driver.c.o
gcc -Invidia_drv_video.so.p -I. -I.. -I../nvidia-include -I/nix/store/jva80ywpsdi9377n4gg0w1z1i9j7f78p-nv-codec-headers-11.1.5.2/include ->
../src/direct/nv-driver.c: In function 'nv_alloc_object':
../src/direct/nv-driver.c:26:29: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast>
   26 |         .pRightsRequested = NULL,
      |                             ^~~~
../src/direct/nv-driver.c:26:29: note: (near initialization for 'alloc.pRightsRequested')
../src/direct/nv-driver.c:27:24: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast>
   27 |         .pAllocParms = params
      |                        ^~~~~~
../src/direct/nv-driver.c:27:24: note: (near initialization for 'alloc.pAllocParms')
../src/direct/nv-driver.c: In function 'nv_rm_control':
../src/direct/nv-driver.c:69:19: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast>
   69 |         .params = params,
      |                   ^~~~~~
../src/direct/nv-driver.c:69:19: note: (near initialization for 'control.params')
../src/direct/nv-driver.c: In function 'nv_get_versions':
../src/direct/nv-driver.c:161:33: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cas>
  161 |         .pDriverVersionBuffer = driverVersionBuffer,
      |                                 ^~~~~~~~~~~~~~~~~~~
../src/direct/nv-driver.c:161:33: note: (near initialization for 'params.pDriverVersionBuffer')
../src/direct/nv-driver.c:162:27: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cas>
  162 |         .pVersionBuffer = versionBuffer,
      |                           ^~~~~~~~~~~~~
../src/direct/nv-driver.c:162:27: note: (near initialization for 'params.pVersionBuffer')
../src/direct/nv-driver.c:163:25: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cas>
  163 |         .pTitleBuffer = titleBuffer
      |                         ^~~~~~~~~~~
../src/direct/nv-driver.c:163:25: note: (near initialization for 'params.pTitleBuffer')
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/nyynbrf5x3ng88i075b9gr4x920hjxk8-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/lib --libexecdir=/ni>
The Meson build system
Version: 1.0.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: nvidia-vaapi-driver
Project version: 0.1
C compiler for the host machine: gcc (gcc 12.2.0 "gcc (GCC) 12.2.0")
C linker for the host machine: gcc ld.bfd 2.40
Host machine cpu family: x86
Host machine cpu: i686
Library m found: YES
Library dl found: YES
Library EGL found: YES
Found pkg-config: /nix/store/cclk9a5z0h3j9fwgzyl0ar69ragkr1fs-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency ffnvcodec found: YES 11.1.5.2
Run-time dependency libva found: YES 1.17.0
Run-time dependency libdrm found: YES 2.4.115
Run-time dependency threads found: YES
Run-time dependency gstreamer-codecparsers-1.0 found: YES 1.20.3
Compiler for C supports arguments -Wno-missing-field-initializers: YES
Compiler for C supports arguments -Wno-unused-parameter: YES
Compiler for C supports arguments -Werror=format: YES
Compiler for C supports arguments -Werror=format-security: YES
Compiler for C supports arguments -Werror=incompatible-pointer-types: YES
Compiler for C supports arguments -Werror=init-self: YES
Compiler for C supports arguments -Werror=int-conversion: YES
Compiler for C supports arguments -Werror=missing-declarations: YES
Compiler for C supports arguments -Werror=missing-prototypes: YES
Compiler for C supports arguments -Werror=pointer-arith: YES
Compiler for C supports arguments -Werror=undef: YES
Compiler for C supports arguments -Werror=vla: YES
Compiler for C supports arguments -Wsuggest-attribute=format: YES
Compiler for C supports arguments -Wwrite-strings: YES
Build targets in project: 1

nvidia-vaapi-driver 0.1

  User defined options
    auto_features: enabled
    bindir       : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/bin
    buildtype    : plain
    includedir   : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/include
    infodir      : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/share/info
    libdir       : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/lib
    libexecdir   : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/libexec
    localedir    : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/share/locale
    mandir       : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/share/man
    prefix       : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9
    sbindir      : /nix/store/ynbiv4v5lwgfzdc74x6wcr24sjcx6viq-nvidia-vaapi-driver-0.0.9/sbin
    wrap_mode    : nodownload

Found ninja-1.11.1 at /nix/store/dbk7j5qliwhgdnp2d2qvy5y7fsmlxvxk-ninja-1.11.1/bin/ninja
meson: enabled parallel building
meson: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j16
[1/16] Compiling C object nvidia_drv_video.so.p/src_backend-common.c.o
[2/16] Compiling C object nvidia_drv_video.so.p/src_list.c.o
[3/16] Compiling C object nvidia_drv_video.so.p/src_jpeg.c.o
[4/16] Compiling C object nvidia_drv_video.so.p/src_mpeg2.c.o
[5/16] Compiling C object nvidia_drv_video.so.p/src_vp8.c.o
[6/16] Compiling C object nvidia_drv_video.so.p/src_vc1.c.o
[7/16] Compiling C object nvidia_drv_video.so.p/src_h264.c.o
[8/16] Compiling C object nvidia_drv_video.so.p/src_mpeg4.c.o
[9/16] Compiling C object nvidia_drv_video.so.p/src_direct_nv-driver.c.o
FAILED: nvidia_drv_video.so.p/src_direct_nv-driver.c.o
gcc -Invidia_drv_video.so.p -I. -I.. -I../nvidia-include -I/nix/store/jva80ywpsdi9377n4gg0w1z1i9j7f78p-nv-codec-headers-11.1.5.2/include ->
../src/direct/nv-driver.c: In function 'nv_alloc_object':
../src/direct/nv-driver.c:26:29: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast>
   26 |         .pRightsRequested = NULL,
      |                             ^~~~
../src/direct/nv-driver.c:26:29: note: (near initialization for 'alloc.pRightsRequested')
../src/direct/nv-driver.c:27:24: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast>
   27 |         .pAllocParms = params
      |                        ^~~~~~
../src/direct/nv-driver.c:27:24: note: (near initialization for 'alloc.pAllocParms')
../src/direct/nv-driver.c: In function 'nv_rm_control':
../src/direct/nv-driver.c:69:19: error: initialization of 'long long unsigned int' from 'void *' makes integer from pointer without a cast>
   69 |         .params = params,
      |                   ^~~~~~
../src/direct/nv-driver.c:69:19: note: (near initialization for 'control.params')
../src/direct/nv-driver.c: In function 'nv_get_versions':
../src/direct/nv-driver.c:161:33: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cas>
  161 |         .pDriverVersionBuffer = driverVersionBuffer,
      |                                 ^~~~~~~~~~~~~~~~~~~
../src/direct/nv-driver.c:161:33: note: (near initialization for 'params.pDriverVersionBuffer')
../src/direct/nv-driver.c:162:27: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cas>
  162 |         .pVersionBuffer = versionBuffer,
      |                           ^~~~~~~~~~~~~
../src/direct/nv-driver.c:162:27: note: (near initialization for 'params.pVersionBuffer')
../src/direct/nv-driver.c:163:25: error: initialization of 'long long unsigned int' from 'char *' makes integer from pointer without a cas>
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
[10/16] Compiling C object nvidia_drv_video.so.p/src_hevc.c.o
[11/16] Compiling C object nvidia_drv_video.so.p/src_direct_direct-export-buf.c.o
[12/16] Compiling C object nvidia_drv_video.so.p/src_vp9.c.o
[13/16] Compiling C object nvidia_drv_video.so.p/src_export-buf.c.o
In function 'findGPUIndexFromFd',
    inlined from 'egl_initExporter' at ../src/export-buf.c:224:5:
../src/export-buf.c:177:24: warning: 'drmDeviceIndex' may be used uninitialized [-Wmaybe-uninitialized]
  177 |                     if (foundDrmDeviceIndex != drmDeviceIndex) {
      |                        ^
../src/export-buf.c: In function 'egl_initExporter':
../src/export-buf.c:121:9: note: 'drmDeviceIndex' was declared here
  121 |     int drmDeviceIndex;
      |         ^~~~~~~~~~~~~~
[14/16] Compiling C object nvidia_drv_video.so.p/src_av1.c.o
[15/16] Compiling C object nvidia_drv_video.so.p/src_vabackend.c.o
FAILED: nvidia_drv_video.so.p/src_vabackend.c.o
gcc -Invidia_drv_video.so.p -I. -I.. -I../nvidia-include -I/nix/store/jva80ywpsdi9377n4gg0w1z1i9j7f78p-nv-codec-headers-11.1.5.2/include ->
In file included from ../src/vabackend.c:3:
../src/vabackend.c: In function 'resolveSurfaces':
../src/vabackend.c:418:13: error: format '%llX' expects argument of type 'long long unsigned int', but argument 6 has type 'CUdeviceptr' {>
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
../src/vabackend.c:2065:9: error: format '%lx' expects argument of type 'long unsigned int', but argument 9 has type 'uint64_t' {aka 'long>
 2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], pt>
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                              ~~>
      |                                                                                                                                   >
      |                                                                                                                                   >
../src/vabackend.h:242:55: note: in definition of macro 'LOG'
  242 | #define LOG(...) logger(__FILE__, __func__, __LINE__, __VA_ARGS__);
      |                                                       ^~~~~~~~~~~
../src/vabackend.c:2065:39: note: format string is defined here
 2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], pt>
      |                                     ~~^
      |                                       |
      |                                       long unsigned int
      |                                     %llx
../src/vabackend.c:2065:9: error: format '%lx' expects argument of type 'long unsigned int', but argument 12 has type 'uint64_t' {aka 'lon>
 2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], pt>
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                                >
      |                                                                                                                                   >
      |                                                                                                                                   >
../src/vabackend.h:242:55: note: in definition of macro 'LOG'
  242 | #define LOG(...) logger(__FILE__, __func__, __LINE__, __VA_ARGS__);
      |                                                       ^~~~~~~~~~~
../src/vabackend.c:2065:49: note: format string is defined here
 2065 |     LOG("Exporting with %d %d %d %d %lx %d %d %lx", ptr->width, ptr->height, ptr->layers[0].offset[0], ptr->layers[0].pitch[0], pt>
      |                                               ~~^
      |                                                 |
      |                                                 long unsigned int
      |                                               %llx
cc1: some warnings being treated as errors
ninja: build stopped: subcommand failed.
```
### Additional context

Qemu virtual environment
GPU: GTX 1070ti

breaks other deps:
```
error: 1 dependencies of derivation '/nix/store/00mpb8knlrz0dyqhjdswhbfwfnp06b7v-opengl-drivers-32bit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lnz2w47ad7l2ikndkflc4jvcni6vbv9p-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/arklbfnsadrbz751xjmllfan1wkvmpx6-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rpylibwgi8naipp4i37fnhh7s4hgbshs-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/76w48dzsk2nb6awf6isqzyf9w39cadcv-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h0qmad4d14wyn6vhkp8yw436vgid8xla-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a6njd6x0p48qhy2m2vqnff54awy9w1ps-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9siq1r4zcha22mgsgwvm97z657cmzj47-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cvn37c5bmmpr73cb8vm9nw8zjarflnwy-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2jdm76mi480xv9jzaa2vhwalsnqs7mw2-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-mpv-0.35.1.drv-0': Directory not empty
error: 1 dependencies of derivation '/nix/store/am4jv7kl0cypv3sc7psg5n5rgx6jzigi-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/swffi3acf7c359wggfpjrmp7z7kbmijh-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vqzdlq7r1623wqv12b2hj8qgkpq41ymj-nixos-system-nixos-23.05.20230326.4361baa.drv' failed to build
```
### Notify maintainers

@NickCao

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7-zen1, NixOS, 23.05 (Stoat), 23.05.20230325.8f40f2f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223520
