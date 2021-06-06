From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 06 Jun 2021 21:29:11 +0000
Message-ID: <123287.c855465860@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#issuecomment-855465860
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've now defined

```
preBuild = ''
    # Generate manpages
    pushd $sourceRoot/doc/
    mkdir mantmp
    ruby docgen.rb mangen
    popd
  '';
```
in `arcan/default.nix`, and commented out the lines in `postUnpack`. My problem is that I now can't build Arcan.

```
$ nix-build -A arcan
this derivation will be built:
  /nix/store/v878zfm34f5w64pz5xfjmsz9x40ncgxn-arcan-0.6.1pre1+unstable=2021-06-02.drv
building '/nix/store/v878zfm34f5w64pz5xfjmsz9x40ncgxn-arcan-0.6.1pre1+unstable=2021-06-02.drv'...
unpacking sources
unpacking source archive /nix/store/l7cm2dkvza7q19lmiy92r97wn53k5c96-source
source root is source
/build/source/external/git /build
/build
setting SOURCE_DATE_EPOCH to timestamp 1622797369 of file source/tests/security/shmpuncher/shmpuncher.c
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/share/doc/arcan -DCMAKE_INSTALL_INFODIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/include -DCMAKE_INSTALL_SBINDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02 -DBUILD_PRESET=everything -DISTR_TAG=Nixpkgs -DENGINE_BUILDTAG=0.6.1pre1+unstable=2021-06-02+Nixpkgs ../src

Build Presets:
        -DBUILD_PRESET=everything client

Audio/Video/Input Support:
        -DVIDEO_PLATFORM=egl-dri, sdl, sdl2, egl-gles
        -DAGP_PLATFORM=gl21, gles2, gles3, stub

VIDEO_PLATFORM=egl-dri options:
        -DHYBRID_SDL=[Off|On] - Enable arcan_sdl output build
        -DHYBRID_HEADLESS=[Off|On] - Enable arcan_headless output build

Cmake Options:
        -DCMAKE_BUILD_TYPE=[Debug|Release|Profile|DebugTrace]
        -DENABLE_WALL_SPAM=[Off|On] - More build warnings
        -DENABLE_SIMD=[On|Off] - Enable SIMD optimized instructions
                -DSIMD_ALIGNED=[Off|On] - SIMD support assumes 16-byte alignment
        -DENABLE_LTO=[Off|On] - Build with Link-Time Optimizations

Dependency Management:
        -DSTATIC_SQLite3=[Off|On] - In-source SQLite3
        -DSTATIC_OPENAL=[Off|On] - In-source OpenAL, see external/README
        -DSTATIC_FREETYPE=[Off|On] - In-source Freetype
        -DSTATIC_LIBUVC=[Off|On] - In-source libuvc

Optional engine flags:
        -DENABLE_LWA=[Off|On] - Build LWA Arcan client (nesting support)
        -DDISABLE_JIT=[Off|On] - Don't Link with luajit51 (even if found)
        -DBUILTIN_LUA=[Off|On] - Static build lua51 (with disable_jit)
        -DNO_FSRV=[Off|On] - Build Arcan without support for frameservers
        -DSHMIF_DISABLE_DEBUGIF=[Off|On] - Remove server- controlled debug layer

Frameserver flags:
Decode:
        -DFSRV_DECODE_UVC=[Off|On] - Add support for libuvc- USB video cameras
Terminal:
        -DFSRV_TERMINAL_NOEXEC=[Off|On] - Lock down 'exec' path from scripts

Install / Autodetection Overrides:
        -D(DISABLE_FSRV_ (encode, decode, net, remoting, terminal, game)=ON
        -D(APPL_DEST, RES_DEST, APIMAN_DEST, MAN_DEST, SCRIPTS_DEST)=/some/path


------------- Configuration Results ---------------


-- Stage 1: dependencies and configuration
evdev           libxkbcommon
linux-usb       detected

---- Configuration results:
compiler        GNU
video           egl-dri
                        +support sdl platform
                        +support headless platform
accel           gl21
audio           openal
input           evdev
headless        egl-dri-rnode
lua             luajit51 dynamic

-- Stage 2, Frameservers and external clients
(a12)  ffmpeg support found, H264 enc/dec enabled
wayland support enabled
game/retro      3D support (lwa)
(decode) addding support for  text-to-speech
(decode) adding support for  probe (libmagic)
encode+opts     tesseract+leptonica(ocr) vnc
encode-opts
remoting support:       a12 vnc
frameservers    terminal game net decode encode encode remoting avfeed

-- Stage 3, LWA Build

-- Stage 4, Linking / Packaging (=>/nix/store/2aiiw26m99lkfin6cv0grs9a32b08c28-arcan-0.6.1pre1+unstable=2021-06-02)
-- Appending sdl platform build--
-- Appending headless platform build--
egl-dri+privsep installing SUID
API- manpages   no mantmp, run ruby docgen.rb in arcan/doc

-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    ISTR_TAG


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
/nix/store/lgp6bl9sjqd7frsr6szcq82b51ayp9y1-stdenv-linux/setup: line 82: pushd: source/doc/: No such file or directory
error: builder for '/nix/store/v878zfm34f5w64pz5xfjmsz9x40ncgxn-arcan-0.6.1pre1+unstable=2021-06-02.drv' failed with exit code 1
```
