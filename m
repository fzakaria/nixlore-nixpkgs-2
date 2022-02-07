From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_x265:_3.4_=E2=86=92_3.5?=
Date: Mon, 07 Feb 2022 01:03:51 +0000
Message-ID: <154347.c1030968793@nixpkgs.nixlore.dev>
In-Reply-To: <154347@nixpkgs.nixlore.dev>
References: <154347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154347#issuecomment-1030968793
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`./test/TestBench` is a binary that isn't being built.

The conditions to build it are a bit screwy:
```cmake
if(ENABLE_ASSEMBLY AND NOT XCODE)
    option(ENABLE_TESTS "Enable Unit Tests" OFF)
    if(ENABLE_TESTS)
        add_subdirectory(test)
    endif()
endif()
```
`ENABLE_ASSEMBLY` is enabled when:
```make
if(ARM OR CROSS_COMPILE_ARM)
    option(ENABLE_ASSEMBLY "Enable use of assembly coded primitives" ON)
```
But that is never set because `arm64` isn't in `ARM_ALIASES`.
```
-- CMAKE_SYSTEM_PROCESSOR value `arm64` is unknown
-- Please add this value near /tmp/nix-build-x265-3.5.drv-0/x265_3.5/source/CMakeLists.txt:84
```
(On M1 `uname -m` returns `arm64`)

Once added:
```cmake
set(ARM_ALIASES armv6l armv6l armv7l armv7a aarch64 arm64)
```
This causes a whole bunch of build errors like so:
```
/Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/common/aarch64/asm-primitives.cpp:104:33: error: use of undeclared identifier 'x265_12bit_pixel_satd_4x4_neon'; did you mean 'x265_pixel_satd_4x4_neon'?
        p.pu[LUMA_4x4].satd   = PFX(pixel_satd_4x4_neon);
                                ^~~~~~~~~~~~~~~~~~~~~~~~
                                x265_pixel_satd_4x4_neon
/Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/common/cpu.h:32:28: note: expanded from macro 'PFX'
#define PFX(name)          PFX2(X265_NS, name)
                           ^
/Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/common/cpu.h:31:28: note: expanded from macro 'PFX2'
#define PFX2(prefix, name) PFX3(prefix, name)
                           ^
/Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/common/cpu.h:30:28: note: expanded from macro 'PFX3'
#define PFX3(prefix, name) prefix ## _ ## name
                           ^
<scratch space>:63:1: note: expanded from here
x265_12bit_pixel_satd_4x4_neon
^
/Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/common/aarch64/pixel-util.h:28:5: note: 'x265_pixel_satd_4x4_neon' declared here
int x265_pixel_satd_4x4_neon(const pixel* pix1, intptr_t stride_pix1, const pixel* pix2, intptr_t stride_pix2);
    ^
In file included from /Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/encoder/analysis.cpp:33:
In file included from /Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/encoder/analysis.h:30:
In file included from /Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/common/predict.h:30:
In file included from /Users/zane.vaniperen/Documents/Coding/nixpkgs/x/x265_3.5/source/common/quant.h:29:
```
