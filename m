From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Wed, 04 May 2022 03:53:48 +0000
Message-ID: <171069.c1116901885@nixpkgs.nixlore.dev>
In-Reply-To: <171069@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#issuecomment-1116901885
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried picking this into my cross-compilation branch, but for some reason it breaks libaom (both for cross and normal compilation). libaom doesn't directly depend on meson, so it puzzles me why it breaks.

Since meson is the only diff I applied, I'm sure it's either flakiness or something related to this bump.

Gonna restart the build to see if that helps, but noting it here already. If libaom is 'just' flaky, it'd be nice to fix that somewhere too (not here then of course).

`libaom` build log
```
unpacking sources
unpacking source archive /nix/store/b1270ck8sdl128kaihcwcxaw6ia6nmwh-source
source root is source
patching sources
applying patch /nix/store/im44badi6hzp0cr5rdy9hzgpa55s2wyx-outputs.patch
patching file build/cmake/aom_install.cmake
Hunk #1 succeeded at 43 (offset 1 line).
Hunk #2 succeeded at 85 (offset 1 line).
patching file build/cmake/pkg_config.cmake
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/yjxi6yf2pysbs12az77ppypalvjdr3fr-libaom-3.3.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/yjxi6yf2pysbs12az77ppypalvjdr3fr-libaom-3.3.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/yjxi6yf2pysbs12az77ppypalvjdr3fr-libaom-3.3.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/yjxi6yf2pysbs12az77ppypalvjdr3fr-libaom-3.3.0/share/doc/AOM -DCMAKE_INSTALL_INFODIR=/nix/store/n7ajnx5vjk7z2c4wh8mjqr7ak8f0i3vr-libaom-3.3.0-bin/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/n7ajnx5vjk7z2c4wh8mjqr7ak8f0i3vr-libaom-3.3.0-bin/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/78jxc78lwsdnd0zdcyz9nla05d6bb1ky-libaom-3.3.0-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/78jxc78lwsdnd0zdcyz9nla05d6bb1ky-libaom-3.3.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/n7ajnx5vjk7z2c4wh8mjqr7ak8f0i3vr-libaom-3.3.0-bin/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/n7ajnx5vjk7z2c4wh8mjqr7ak8f0i3vr-libaom-3.3.0-bin/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/yjxi6yf2pysbs12az77ppypalvjdr3fr-libaom-3.3.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/yjxi6yf2pysbs12az77ppypalvjdr3fr-libaom-3.3.0 -DBUILD_SHARED_LIBS=ON -DENABLE_TESTS=OFF 
-- The C compiler identification is GNU 11.3.0
-- The CXX compiler identification is GNU 11.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Git: /build/git  
-- Found Perl: /nix/store/j72mw6h364nmk7l3mq6gqwjd568l7r8l-perl-5.34.1/bin/perl (found version "5.34.1") 
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
--- aom_configure: Detected CPU: x86_64
Running C compiler test: inline_check_1
-- Performing Test C_TEST_COMPILED
-- Performing Test C_TEST_COMPILED - Success
Running CXX compiler test: inline_check_1
-- Performing Test CXX_TEST_COMPILED
-- Performing Test CXX_TEST_COMPILED - Success
Running C compiler test: unistd_check
-- Performing Test C_TEST_COMPILED
-- Performing Test C_TEST_COMPILED - Success
Running CXX compiler test: unistd_check
-- Performing Test CXX_TEST_COMPILED
-- Performing Test CXX_TEST_COMPILED - Success
Running C compiler test: fenv_check
-- Performing Test C_TEST_COMPILED
-- Performing Test C_TEST_COMPILED - Success
Checking C compiler flag support for: -std=c99
-- Performing Test HAVE_C_FLAG
-- Performing Test HAVE_C_FLAG - Success
Checking C compiler flag support for: -std=c++11
-- Performing Test HAVE_CXX_FLAG
-- Performing Test HAVE_CXX_FLAG - Success
Checking C compiler flag support for: -Wall
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wall
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wdisabled-optimization
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wdisabled-optimization
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wextra
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wextra
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wfloat-conversion
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wfloat-conversion
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wformat=2
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wformat=2
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wimplicit-function-declaration
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wlogical-op
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wlogical-op
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wpointer-arith
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wpointer-arith
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wshorten-64-to-32
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Failed
Checking C++ compiler flag support for: -Wshorten-64-to-32
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Failed
Checking C compiler flag support for: -Wsign-compare
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wsign-compare
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wstring-conversion
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Failed
Checking C++ compiler flag support for: -Wstring-conversion
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Failed
Checking C compiler flag support for: -Wtype-limits
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wtype-limits
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wuninitialized
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wuninitialized
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wunused
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wunused
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wvla
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wvla
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wstack-usage=100000
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -Wstack-usage=240000
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wshadow
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -Wundef
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -D_LARGEFILE_SOURCE
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -D_LARGEFILE_SOURCE
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
Checking C compiler flag support for: -D_FILE_OFFSET_BITS=64
-- Performing Test C_FLAG_SUPPORTED
-- Performing Test C_FLAG_SUPPORTED - Success
Checking C++ compiler flag support for: -D_FILE_OFFSET_BITS=64
-- Performing Test CXX_FLAG_SUPPORTED
-- Performing Test CXX_FLAG_SUPPORTED - Success
-- Found PythonInterp: /nix/store/wmx38g1b53i0ihmdm7704dcn3b7ar0m6-python3-3.9.12/bin/python (found version "3.9.12") 
-- Performing Test FLAG_SUPPORTED
-- Performing Test FLAG_SUPPORTED - Success
Checking C compiler flag support for: -msse2
-- Performing Test HAVE_C_FLAG
-- Performing Test HAVE_C_FLAG - Success
Checking C compiler flag support for: -msse2
-- Performing Test HAVE_CXX_FLAG
-- Performing Test HAVE_CXX_FLAG - Success
Checking C compiler flag support for: -msse3
-- Performing Test HAVE_C_FLAG
-- Performing Test HAVE_C_FLAG - Success
Checking C compiler flag support for: -msse3
-- Performing Test HAVE_CXX_FLAG
-- Performing Test HAVE_CXX_FLAG - Success
Checking C compiler flag support for: -mssse3
-- Performing Test HAVE_C_FLAG
-- Performing Test HAVE_C_FLAG - Success
Checking C compiler flag support for: -mssse3
-- Performing Test HAVE_CXX_FLAG
-- Performing Test HAVE_CXX_FLAG - Success
Checking C compiler flag support for: -msse4.1
-- Performing Test HAVE_C_FLAG
-- Performing Test HAVE_C_FLAG - Success
Checking C compiler flag support for: -msse4.1
-- Performing Test HAVE_CXX_FLAG
-- Performing Test HAVE_CXX_FLAG - Success
Checking C compiler flag support for: -msse4.2
-- Performing Test HAVE_C_FLAG
-- Performing Test HAVE_C_FLAG - Success
Checking C compiler flag support for: -msse4.2
-- Performing Test HAVE_CXX_FLAG
-- Performing Test HAVE_CXX_FLAG - Success
Checking C compiler flag support for: -mavx2
-- Performing Test HAVE_C_FLAG
-- Performing Test HAVE_C_FLAG - Success
Checking C compiler flag support for: -mavx2
-- Performing Test HAVE_CXX_FLAG
-- Performing Test HAVE_CXX_FLAG - Success
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) 
--- Cannot find doxygen(version 1.8.10 or newer), ENABLE_DOCS turned off.
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j8 -l8 SHELL=/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash
[  0%] Updating version info if necessary.
[  0%] Built target aom_version_check
[  1%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/convert_argb.cc.o
[  1%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/planar_functions.cc.o
[  1%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/row_any.cc.o
[  2%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/row_common.cc.o
[  2%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/row_gcc.cc.o
[  2%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/cpu_id.cc.o
[  2%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/row_mips.cc.o
[  2%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/row_neon.cc.o
[  2%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/row_neon64.cc.o
[  3%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/row_win.cc.o
[  3%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale.cc.o
[  3%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale_any.cc.o
[  3%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale_common.cc.o
[  3%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale_gcc.cc.o
[  4%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale_mips.cc.o
[  4%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale_neon.cc.o
[  4%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale_neon64.cc.o
[  4%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale_win.cc.o
[  5%] Building CXX object CMakeFiles/yuv.dir/third_party/libyuv/source/scale_uv.cc.o
[  5%] Built target yuv
[  5%] Building C object CMakeFiles/aom_version.dir/gen_src/aom_version_dummy.c.o
[  5%] Linking C shared library libaom_version.so
[  6%] Built target aom_version
[  6%] Building CXX object CMakeFiles/webm.dir/third_party/libwebm/common/hdr_util.cc.o
[  6%] Building CXX object CMakeFiles/webm.dir/third_party/libwebm/mkvmuxer/mkvmuxerutil.cc.o
[  6%] Building CXX object CMakeFiles/webm.dir/third_party/libwebm/mkvmuxer/mkvwriter.cc.o
[  6%] Building CXX object CMakeFiles/webm.dir/third_party/libwebm/mkvparser/mkvparser.cc.o
[  6%] Building CXX object CMakeFiles/webm.dir/third_party/libwebm/mkvparser/mkvreader.cc.o
[  7%] Building CXX object CMakeFiles/webm.dir/third_party/libwebm/mkvmuxer/mkvmuxer.cc.o
[  7%] Built target webm
[  7%] Writing aom.pc
[  7%] Building C object CMakeFiles/aom_pc.dir/gen_src/aom_pc_dummy.c.o
[  8%] Linking C shared library libaom_pc.so
[  8%] Built target aom_pc
[  8%] Building C object CMakeFiles/aom_rtcd.dir/aom_dsp/aom_dsp_rtcd.c.o
[  8%] Building C object CMakeFiles/aom_rtcd.dir/av1/common/av1_rtcd.c.o
[  9%] Building C object CMakeFiles/aom_rtcd.dir/aom_scale/aom_scale_rtcd.c.o
[  9%] Built target aom_rtcd
[  9%] Building C object CMakeFiles/aom_encoder_app_util.dir/common/ivfenc.c.o
[  9%] Building C object CMakeFiles/aom_encoder_app_util.dir/common/video_writer.c.o
[ 10%] Building C object CMakeFiles/aom_encoder_app_util.dir/common/warnings.c.o
[ 10%] Building C object CMakeFiles/aom_encoder_app_util.dir/common/y4minput.c.o
[ 10%] Building C object CMakeFiles/aom_encoder_app_util.dir/examples/encoder_util.c.o
[ 10%] Building CXX object CMakeFiles/aom_encoder_app_util.dir/common/webmenc.cc.o
[ 10%] Built target aom_encoder_app_util
[ 11%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/binary_codes_writer.c.o
[ 11%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/bitwriter.c.o
[ 11%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/blk_sse_sum.c.o
[ 11%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/entenc.c.o
[ 11%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/fwd_txfm.c.o
[ 12%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/grain_table.c.o
[ 12%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/noise_model.c.o
[ 12%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/noise_util.c.o
[ 12%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/psnr.c.o
[ 13%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/quantize.c.o
[ 13%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/sad.c.o
[ 13%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/aom_convolve_copy_sse2.c.o
[ 13%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/aom_subpixel_8t_intrin_sse2.c.o
[ 13%] Building C object CMakeFiles/aom_dsp_decoder.dir/aom_dsp/binary_codes_reader.c.o
[ 13%] Building C object CMakeFiles/aom_dsp_decoder.dir/aom_dsp/bitreader.c.o
[ 14%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/aom_asm_stubs.c.o
[ 14%] Building C object CMakeFiles/aom_dsp_decoder.dir/aom_dsp/entdec.c.o
[ 14%] Built target aom_dsp_decoder
[ 14%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/fft_sse2.c.o
[ 14%] Building C object CMakeFiles/aom_dsp.dir/gen_src/aom_av1_dummy.c.o
[ 14%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/aom_convolve.c.o
[ 14%] Building C object CMakeFiles/aom_dsp.dir/gen_src/aom_dsp_dummy.c.o
[ 14%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/sad_av1.c.o
[ 14%] Built target aom_dsp
[ 14%] Building C object CMakeFiles/aom_encoder_stats.dir/stats/aomstats.c.o
[ 15%] Building C object CMakeFiles/aom_encoder_stats.dir/stats/rate_hist.c.o
[ 16%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/bitreader_buffer.c.o
[ 16%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/bitwriter_buffer.c.o
[ 16%] Built target aom_encoder_stats
[ 16%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/blend_a64_hmask.c.o
[ 16%] Building C object CMakeFiles/aom_common_app_util.dir/av1/arg_defs.c.o
[ 16%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/blend_a64_mask.c.o
[ 16%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/highbd_convolve_sse2.c.o
[ 16%] Building C object CMakeFiles/aom_common_app_util.dir/common/args_helper.c.o
[ 16%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/blend_a64_vmask.c.o
[ 16%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/sse.c.o
[ 16%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/highbd_intrapred_sse2.c.o
[ 16%] Building C object CMakeFiles/aom_common_app_util.dir/common/args.c.o
[ 16%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/ssim.c.o
[ 17%] Building C object CMakeFiles/aom_common_app_util.dir/common/av1_config.c.o
[ 18%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/entcode.c.o
[ 18%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/fft.c.o
[ 18%] Built target generate_exports
[ 18%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/highbd_loopfilter_sse2.c.o
[ 19%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/sum_squares.c.o
[ 19%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/fwd_txfm_sse2.c.o
[ 19%] Building C object CMakeFiles/aom_common_app_util.dir/common/md5_utils.c.o
[ 20%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/intrapred_sse2.c.o
[ 20%] Building C object CMakeFiles/aom_common_app_util.dir/common/tools_common.c.o
[ 20%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/loopfilter_sse2.c.o
[ 20%] Building C object CMakeFiles/aom_dsp_encoder.dir/aom_dsp/variance.c.o
[ 20%] Building C object CMakeFiles/aom_common_app_util.dir/common/rawenc.c.o
[ 20%] Building C object CMakeFiles/aom_common_app_util.dir/common/y4menc.c.o
[ 20%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/intrapred.c.o
[ 21%] Building C object CMakeFiles/aom_common_app_util.dir/common/ivfdec.c.o
[ 22%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/highbd_quantize_intrin_sse2.c.o
[ 22%] Built target aom_common_app_util
[ 22%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/highbd_subtract_sse2.c.o
[ 22%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/highbd_variance_sse2.c.o
[ 22%] Building C object CMakeFiles/aom_dsp_common_sse2_intrinsics.dir/aom_dsp/x86/avg_intrin_sse2.c.o
[ 22%] Built target aom_dsp_common_sse2_intrinsics
[ 22%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/quantize_sse2.c.o
[ 22%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/adaptive_quantize_sse2.c.o
[ 23%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/highbd_adaptive_quantize_sse2.c.o
[ 23%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/blk_sse_sum_sse2.c.o
[ 23%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/sum_squares_sse2.c.o
[ 23%] Building C object CMakeFiles/aom_dsp_encoder_sse2_intrinsics.dir/aom_dsp/x86/variance_sse2.c.o
[ 23%] Built target aom_dsp_encoder_sse2_intrinsics
[ 24%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/subtract.c.o
[ 24%] Building C object CMakeFiles/aom_dsp_common_sse4_1_intrinsics.dir/aom_dsp/x86/blend_a64_hmask_sse4.c.o
[ 25%] Building C object CMakeFiles/aom_dsp_common_sse4_1_intrinsics.dir/aom_dsp/x86/blend_a64_mask_sse4.c.o
[ 25%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/odintrin.c.o
[ 25%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/loopfilter.c.o
[ 25%] Building C object CMakeFiles/aom_dsp_common.dir/aom_dsp/avg.c.o
[ 25%] Building C object CMakeFiles/aom_dsp_common_avx2_intrinsics.dir/aom_dsp/x86/aom_convolve_copy_avx2.c.o
[ 25%] Building C object CMakeFiles/aom_dsp_common_sse4_1_intrinsics.dir/aom_dsp/x86/blend_a64_vmask_sse4.c.o
[ 25%] Built target aom_dsp_common
[ 25%] Building C object CMakeFiles/aom_dsp_common_avx2_intrinsics.dir/aom_dsp/x86/aom_subpixel_8t_intrin_avx2.c.o
[ 25%] Building C object CMakeFiles/aom_dsp_common_avx2_intrinsics.dir/aom_dsp/x86/fft_avx2.c.o
[ 25%] Building C object CMakeFiles/aom_dsp_encoder_sse4_1_intrinsics.dir/aom_dsp/x86/highbd_variance_sse4.c.o
[ 26%] Building C object CMakeFiles/aom_dsp_encoder_avx_intrinsics.dir/aom_dsp/x86/aom_quantize_avx.c.o
[ 27%] Building C object CMakeFiles/aom_dsp_encoder_sse4_1_intrinsics.dir/aom_dsp/x86/sse_sse4.c.o
[ 28%] Building C object CMakeFiles/aom_dsp_encoder_ssse3_intrinsics.dir/aom_dsp/x86/masked_sad_intrin_ssse3.c.o
[ 28%] Built target aom_dsp_encoder
[ 28%] Building C object CMakeFiles/aom_dsp_encoder_sse4_1_intrinsics.dir/aom_dsp/x86/obmc_sad_sse4.c.o
[ 28%] Built target aom_dsp_common_sse4_1_intrinsics
[ 28%] Building C object CMakeFiles/aom_dsp_common_ssse3_intrinsics.dir/aom_dsp/x86/aom_subpixel_8t_intrin_ssse3.c.o
[ 28%] Built target aom_dsp_encoder_avx_intrinsics
[ 28%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/masked_sad_intrin_avx2.c.o
[ 29%] Building C object CMakeFiles/aom_dsp_common_avx2_intrinsics.dir/aom_dsp/x86/highbd_convolve_avx2.c.o
[ 30%] Building C object CMakeFiles/aom_dsp_common_ssse3_intrinsics.dir/aom_dsp/x86/highbd_convolve_ssse3.c.o
[ 30%] Building C object CMakeFiles/aom_dsp_common_ssse3_intrinsics.dir/aom_dsp/x86/intrapred_ssse3.c.o
[ 30%] Building C object CMakeFiles/aom_dsp_common_avx2_intrinsics.dir/aom_dsp/x86/highbd_loopfilter_avx2.c.o
[ 30%] Building C object CMakeFiles/aom_dsp_encoder_sse4_1_intrinsics.dir/aom_dsp/x86/obmc_variance_sse4.c.o
[ 30%] Building C object CMakeFiles/aom_dsp_common_avx2_intrinsics.dir/aom_dsp/x86/intrapred_avx2.c.o
[ 30%] Building C object CMakeFiles/aom_dsp_encoder_ssse3_intrinsics.dir/aom_dsp/x86/masked_sad4d_ssse3.c.o
[ 31%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/adaptive_quantize_avx2.c.o
[ 31%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/highbd_quantize_intrin_avx2.c.o
[ 31%] Building C object CMakeFiles/aom_dsp_encoder_ssse3_intrinsics.dir/aom_dsp/x86/quantize_ssse3.c.o
[ 31%] Built target aom_dsp_common_ssse3_intrinsics
[ 31%] Building C object CMakeFiles/aom_dsp_encoder_ssse3_intrinsics.dir/aom_dsp/x86/masked_variance_intrin_ssse3.c.o
[ 31%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/highbd_adaptive_quantize_avx2.c.o
[ 31%] Built target aom_dsp_encoder_sse4_1_intrinsics
[ 31%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/sad4d_avx2.c.o
[ 31%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/subtract_avx2.c.o
[ 31%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/sad_avx2.c.o
[ 32%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/sad_highbd_avx2.c.o
[ 32%] Building C object CMakeFiles/aom_dsp_common_avx2_intrinsics.dir/aom_dsp/x86/blend_a64_mask_avx2.c.o
[ 33%] Building C object CMakeFiles/aom_dsp_common_avx2_intrinsics.dir/aom_dsp/x86/avg_intrin_avx2.c.o
[ 33%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/sad_impl_avx2.c.o
[ 33%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/variance_avx2.c.o
[ 33%] Built target aom_dsp_common_avx2_intrinsics
[ 33%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/highbd_variance_avx2.c.o
[ 33%] Building C object CMakeFiles/aom_dsp_encoder_ssse3_intrinsics.dir/aom_dsp/x86/jnt_variance_ssse3.c.o
[ 33%] Building C object CMakeFiles/aom_av1_common.dir/common/args_helper.c.o
[ 33%] Building C object CMakeFiles/aom_av1_common.dir/av1/arg_defs.c.o
[ 34%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/alloccommon.c.o
[ 34%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/av1_inv_txfm1d.c.o
[ 34%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/av1_inv_txfm2d.c.o
[ 34%] Building C object CMakeFiles/aom_scale.dir/aom_scale/generic/aom_scale.c.o
[ 34%] Building C object CMakeFiles/aom_scale.dir/aom_scale/generic/gen_scalers.c.o
[ 34%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/av1_loopfilter.c.o
[ 34%] Building C object CMakeFiles/aom_scale.dir/aom_scale/generic/yv12config.c.o
[ 35%] Building C object CMakeFiles/aom_dsp_encoder_ssse3_intrinsics.dir/aom_dsp/x86/variance_impl_ssse3.c.o
[ 36%] Building C object CMakeFiles/aom_scale.dir/aom_scale/generic/yv12extend.c.o
[ 36%] Built target aom_scale
[ 36%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/av1_txfm.c.o
[ 37%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/blockd.c.o
[ 37%] Building C object CMakeFiles/aom_dsp_encoder_ssse3_intrinsics.dir/aom_dsp/x86/jnt_sad_ssse3.c.o
[ 37%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/sse_avx2.c.o
[ 38%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/variance_impl_avx2.c.o
[ 38%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/cdef.c.o
[ 38%] Building C object CMakeFiles/aom_av1_decoder.dir/av1/av1_dx_iface.c.o
[ 38%] Built target aom_dsp_encoder_ssse3_intrinsics
[ 38%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/cdef_block.c.o
[ 38%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/obmc_variance_avx2.c.o
[ 39%] Building C object CMakeFiles/aom_av1_decoder.dir/av1/decoder/decodeframe.c.o
[ 39%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/cfl.c.o
[ 39%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/obmc_sad_avx2.c.o
[ 39%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/blk_sse_sum_avx2.c.o
[ 39%] Building C object CMakeFiles/aom_dsp_encoder_avx2_intrinsics.dir/aom_dsp/x86/sum_squares_avx2.c.o
[ 39%] Built target aom_dsp_encoder_avx2_intrinsics
[ 39%] Building C object CMakeFiles/aom_av1_decoder.dir/av1/decoder/decoder.c.o
[ 39%] Building C object CMakeFiles/aom_av1_decoder.dir/av1/decoder/decodemv.c.o
[ 40%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/debugmodes.c.o
[ 40%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/convolve.c.o
[ 40%] Building C object CMakeFiles/aom_av1_decoder.dir/av1/decoder/decodetxb.c.o
[ 40%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/entropy.c.o
[ 40%] Building C object CMakeFiles/aom_av1_decoder.dir/av1/decoder/detokenize.c.o
[ 41%] Building C object CMakeFiles/aom_av1_decoder.dir/av1/decoder/grain_synthesis.c.o
[ 41%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/entropymode.c.o
[ 41%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/entropymv.c.o
[ 41%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/frame_buffers.c.o
[ 42%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/idct.c.o
[ 42%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/mvref_common.c.o
[ 42%] Building C object CMakeFiles/aom_av1_decoder.dir/av1/decoder/obu.c.o
[ 42%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/obu_util.c.o
[ 42%] Built target aom_av1_decoder
[ 42%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/pred_common.c.o
[ 43%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/quant_common.c.o
[ 43%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/reconinter.c.o
[ 43%] Building C object CMakeFiles/aom_av1_encoder_sse3_intrinsics.dir/av1/encoder/x86/ml_sse3.c.o
[ 43%] Building C object CMakeFiles/aom_av1_common_ssse3_intrinsics.dir/av1/common/cdef_block_ssse3.c.o
[ 43%] Built target aom_av1_encoder_sse3_intrinsics
[ 43%] Building C object CMakeFiles/aom_av1_common_ssse3_intrinsics.dir/av1/common/x86/av1_inv_txfm_ssse3.c.o
[ 43%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/av1_fwd_txfm_sse2.c.o
[ 43%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/reconintra.c.o
[ 43%] Building C object CMakeFiles/aom_av1_common_ssse3_intrinsics.dir/av1/common/x86/cfl_ssse3.c.o
[ 43%] Building C object CMakeFiles/aom_av1_common_sse2_intrinsics.dir/av1/common/cdef_block_sse2.c.o
[ 43%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/av1_cx_iface.c.o
[ 43%] Building C object CMakeFiles/aom_util.dir/aom_util/aom_thread.c.o
[ 43%] Building C object CMakeFiles/aom_util.dir/aom_util/debug_util.c.o
[ 43%] Built target aom_util
[ 44%] Building C object CMakeFiles/aom_av1_common_sse2_intrinsics.dir/av1/common/x86/cfl_sse2.c.o
[ 44%] Building C object CMakeFiles/aom_mem.dir/aom_mem/aom_mem.c.o
[ 44%] Built target aom_mem
[ 44%] Building C object CMakeFiles/aom_av1_common_sse2_intrinsics.dir/av1/common/x86/convolve_2d_sse2.c.o
[ 44%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/resize.c.o
[ 45%] Building C object CMakeFiles/aom_av1_encoder_ssse3_intrinsics.dir/av1/encoder/x86/reconinter_enc_ssse3.c.o
[ 45%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/restoration.c.o
[ 45%] Building C object CMakeFiles/aom_av1_common_sse2_intrinsics.dir/av1/common/x86/convolve_sse2.c.o
[ 45%] Building C object CMakeFiles/aom_av1_common_sse2_intrinsics.dir/av1/common/x86/jnt_convolve_sse2.c.o
[ 45%] Built target aom_av1_encoder_ssse3_intrinsics
[ 46%] Building C object CMakeFiles/aom_av1_common_sse2_intrinsics.dir/av1/common/x86/wiener_convolve_sse2.c.o
[ 46%] Building C object CMakeFiles/aom_av1_common_sse2_intrinsics.dir/av1/common/x86/warp_plane_sse2.c.o
[ 46%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/scan.c.o
[ 47%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/scale.c.o
[ 47%] Built target aom_av1_common_sse2_intrinsics
[ 47%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/seg_common.c.o
[ 47%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/thread_common.c.o
[ 47%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/av1_k_means_sse2.c.o
[ 47%] Building C object CMakeFiles/aom_av1_common_ssse3_intrinsics.dir/av1/common/x86/jnt_convolve_ssse3.c.o
[ 47%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/aq_complexity.c.o
[ 48%] Building C object CMakeFiles/aom_av1_common_ssse3_intrinsics.dir/av1/common/x86/highbd_wiener_convolve_ssse3.c.o
[ 49%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/aq_cyclicrefresh.c.o
[ 49%] Building C object CMakeFiles/aom_av1_common_ssse3_intrinsics.dir/av1/common/x86/reconinter_ssse3.c.o
[ 49%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/tile_common.c.o
[ 49%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/av1_quantize_sse2.c.o
[ 50%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/timing.c.o
[ 50%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/txb_common.c.o
[ 50%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/aq_variance.c.o
[ 51%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/encodetxb_sse2.c.o
[ 51%] Building C object CMakeFiles/aom_av1_common.dir/av1/common/warped_motion.c.o
[ 51%] Building C object CMakeFiles/aom_av1_common_ssse3_intrinsics.dir/av1/common/x86/highbd_convolve_2d_ssse3.c.o
[ 51%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/allintra_vis.c.o
[ 51%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/highbd_block_error_intrin_sse2.c.o
[ 51%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/error_intrin_sse2.c.o
[ 51%] Building C object CMakeFiles/aom_av1_common_ssse3_intrinsics.dir/av1/common/x86/resize_ssse3.c.o
[ 51%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/highbd_temporal_filter_sse2.c.o
[ 51%] Built target aom_av1_common
[ 51%] Built target aom_av1_common_ssse3_intrinsics
[ 51%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/temporal_filter_sse2.c.o
[ 51%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/av1_fwd_txfm2d.c.o
[ 51%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/wedge_utils_sse2.c.o
[ 52%] Building C object CMakeFiles/aom_av1_encoder_sse2_intrinsics.dir/av1/encoder/x86/reconinter_enc_sse2.c.o
[ 52%] Built target aom_av1_encoder_sse2_intrinsics
[ 52%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/cnn.c.o
[ 52%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/bitstream.c.o
[ 53%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/av1_quantize.c.o
[ 53%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/av1_fwd_txfm1d.c.o
[ 53%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/compound_type.c.o
[ 53%] Building C object CMakeFiles/aom_dsp_encoder_sse2.dir/gen_src/aom_dsp_encoder_sse2_dummy.c.o
[ 53%] Linking C static library libaom_dsp_encoder_sse2.a
[ 53%] Built target aom_dsp_encoder_sse2
[ 53%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/context_tree.c.o
[ 53%] Building C object CMakeFiles/aom_dsp_common_sse2.dir/gen_src/aom_dsp_common_sse2_dummy.c.o
[ 53%] Linking C static library libaom_dsp_common_sse2.a
[ 53%] Built target aom_dsp_common_sse2
[ 53%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/av1_quantize_avx2.c.o
[ 54%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/av1_highbd_quantize_avx2.c.o
[ 55%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/corner_detect.c.o
[ 55%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/corner_match.c.o
[ 55%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/corner_match_avx2.c.o
[ 55%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/cdef_block_avx2.c.o
[ 55%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/cost.c.o
[ 55%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/error_intrin_avx2.c.o
[ 55%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/encodeframe.c.o
[ 55%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/highbd_block_error_intrin_avx2.c.o
[ 56%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/av1_inv_txfm_avx2.c.o
[ 56%] Building C object CMakeFiles/aom_av1_encoder_sse42_intrinsics.dir/av1/encoder/x86/hash_sse42.c.o
[ 56%] Built target aom_av1_encoder_sse42_intrinsics
[ 56%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/cfl_avx2.c.o
[ 57%] Building C object CMakeFiles/aom_av1_encoder_sse4_intrinsics.dir/av1/encoder/x86/av1_fwd_txfm1d_sse4.c.o
[ 57%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/cdef_block_sse4.c.o
[ 57%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/av1_fwd_txfm2d_avx2.c.o
[ 58%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/highbd_fwd_txfm_avx2.c.o
[ 58%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/convolve_2d_avx2.c.o
[ 58%] Building C object CMakeFiles/aom_av1_encoder_sse4_intrinsics.dir/av1/encoder/x86/av1_fwd_txfm2d_sse4.c.o
[ 58%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/av1_convolve_horiz_rs_sse4.c.o
[ 59%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/encodeframe_utils.c.o
[ 59%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/av1_convolve_scale_sse4.c.o
[ 59%] Building C object CMakeFiles/aom_av1_encoder_sse4_intrinsics.dir/av1/encoder/x86/av1_highbd_quantize_sse4.c.o
[ 60%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/av1_txfm_sse4.c.o
[ 60%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/filterintra_sse4.c.o
[ 60%] Building C object CMakeFiles/aom_av1_encoder_sse4_intrinsics.dir/av1/encoder/x86/corner_match_sse4.c.o
[ 60%] Building C object CMakeFiles/aom_av1_encoder_sse4_intrinsics.dir/av1/encoder/x86/encodetxb_sse4.c.o
[ 60%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/highbd_convolve_2d_sse4.c.o
[ 61%] Building C object CMakeFiles/aom_av1_encoder_sse4_intrinsics.dir/av1/encoder/x86/highbd_fwd_txfm_sse4.c.o
[ 61%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/convolve_avx2.c.o
[ 61%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/highbd_inv_txfm_sse4.c.o
[ 61%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/encodetxb_avx2.c.o
[ 61%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/highbd_convolve_2d_avx2.c.o
[ 61%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/encodemb.c.o
[ 61%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/wedge_utils_avx2.c.o
[ 62%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/highbd_inv_txfm_avx2.c.o
[ 62%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/rdopt_avx2.c.o
[ 62%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/encodemv.c.o
[ 62%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/encode_strategy.c.o
[ 63%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/av1_k_means_avx2.c.o
[ 63%] Building C object CMakeFiles/aom_av1_encoder_sse4_intrinsics.dir/av1/encoder/x86/rdopt_sse4.c.o
[ 63%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/encoder.c.o
[ 63%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/temporal_filter_avx2.c.o
[ 63%] Building C object CMakeFiles/aom_av1_encoder_sse4_intrinsics.dir/av1/encoder/x86/pickrst_sse4.c.o
[ 63%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/highbd_temporal_filter_avx2.c.o
[ 63%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/intra_edge_sse4.c.o
[ 63%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/highbd_jnt_convolve_avx2.c.o
[ 64%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/highbd_warp_plane_sse4.c.o
[ 64%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/pickrst_avx2.c.o
[ 64%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/reconinter_sse4.c.o
[ 64%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/highbd_jnt_convolve_sse4.c.o
[ 64%] Built target aom_av1_encoder_sse4_intrinsics
[ 64%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/highbd_wiener_convolve_avx2.c.o
[ 64%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/selfguided_sse4.c.o
[ 64%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/highbd_warp_affine_avx2.c.o
[ 65%] Building C object CMakeFiles/aom_av1_common_sse4_intrinsics.dir/av1/common/x86/warp_plane_sse4.c.o
[ 65%] Building C object CMakeFiles/aom_av1_encoder_avx2_intrinsics.dir/av1/encoder/x86/cnn_avx2.c.o
[ 65%] Built target aom_av1_common_sse4_intrinsics
[ 65%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/jnt_convolve_avx2.c.o
[ 65%] Built target aom_av1_encoder_avx2_intrinsics
[ 66%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/reconinter_avx2.c.o
[ 66%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/selfguided_avx2.c.o
[ 66%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/encodetxb.c.o
[ 66%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/warp_plane_avx2.c.o
[ 67%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/encoder_utils.c.o
[ 67%] Building C object CMakeFiles/aom_av1_common_avx2_intrinsics.dir/av1/common/x86/wiener_convolve_avx2.c.o
[ 67%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/ethread.c.o
[ 67%] Built target aom_av1_common_avx2_intrinsics
[ 67%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/external_partition.c.o
[ 68%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/firstpass.c.o
[ 68%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/global_motion.c.o
[ 68%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/global_motion_facade.c.o
[ 68%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/gop_structure.c.o
[ 68%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/hash.c.o
[ 69%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/hash_motion.c.o
[ 69%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/hybrid_fwd_txfm.c.o
[ 69%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/interp_search.c.o
[ 69%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/level.c.o
[ 70%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/lookahead.c.o
[ 70%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/mcomp.c.o
[ 70%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/ml.c.o
[ 70%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/motion_search_facade.c.o
[ 70%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/mv_prec.c.o
[ 71%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/palette.c.o
[ 71%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/partition_search.c.o
[ 71%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/partition_strategy.c.o
[ 71%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/pass2_strategy.c.o
[ 71%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/pickcdef.c.o
[ 72%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/picklpf.c.o
[ 72%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/pickrst.c.o
[ 72%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/ransac.c.o
[ 72%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/ratectrl.c.o
[ 73%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/rd.c.o
[ 73%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/rdopt.c.o
[ 73%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/nonrd_pickmode.c.o
[ 73%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/extend.c.o
[ 73%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/reconinter_enc.c.o
[ 73%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/segmentation.c.o
[ 74%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/speed_features.c.o
[ 74%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/superres_scale.c.o
[ 74%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/svc_layercontext.c.o
[ 74%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/temporal_filter.c.o
[ 74%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/thirdpass.c.o
[ 75%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/tokenize.c.o
[ 75%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/tpl_model.c.o
[ 75%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/tx_search.c.o
[ 75%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/txb_rdopt.c.o
[ 76%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/intra_mode_search.c.o
[ 76%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/wedge_utils.c.o
[ 76%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/var_based_part.c.o
[ 76%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/av1_noise_estimate.c.o
[ 76%] Building C object CMakeFiles/aom_av1_encoder.dir/third_party/fastfeat/fast.c.o
[ 77%] Building C object CMakeFiles/aom_av1_encoder.dir/third_party/fastfeat/fast_9.c.o
[ 77%] Building C object CMakeFiles/aom_av1_encoder.dir/third_party/fastfeat/nonmax.c.o
[ 77%] Building C object CMakeFiles/aom_av1_encoder.dir/third_party/vector/vector.c.o
[ 77%] Building C object CMakeFiles/aom_av1_encoder.dir/av1/encoder/dwt.c.o
[ 77%] Built target aom_av1_encoder
[ 77%] Building C object CMakeFiles/aom_av1_encoder_ssse3.dir/gen_src/aom_av1_encoder_ssse3_dummy.c.o
[ 78%] Building C object CMakeFiles/aom_av1_encoder_sse2.dir/gen_src/aom_av1_encoder_sse2_dummy.c.o
[ 78%] Building C object CMakeFiles/aom_decoder_app_util.dir/common/obudec.c.o
[ 78%] Building C object CMakeFiles/aom_decoder_app_util.dir/common/video_reader.c.o
[ 78%] Linking C static library libaom_av1_encoder_sse2.a
[ 78%] Linking C static library libaom_av1_encoder_ssse3.a
[ 78%] Built target aom_av1_encoder_sse2
[ 79%] Building CXX object CMakeFiles/aom_decoder_app_util.dir/common/webmdec.cc.o
[ 79%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_ssse3/quantize_ssse3_x86_64.asm.o
[ 79%] Built target aom_av1_encoder_ssse3
[ 79%] Building ASM object /build/source/build/asm_objects/aom_av1_encoder_sse2/dct_sse2.asm.o
[ 79%] Building ASM object /build/source/build/asm_objects/aom_av1_encoder_sse2/error_sse2.asm.o
[ 79%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_ssse3/quantize_ssse3_x86_64.asm.o
[ 80%] Building ASM object /build/source/build/asm_objects/aom_av1_encoder_ssse3/av1_quantize_ssse3_x86_64.asm.o
[ 80%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/aom_high_subpixel_8t_sse2.asm.o
[ 80%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/aom_high_subpixel_bilinear_sse2.asm.o
[ 80%] Building ASM object /build/source/build/asm_objects/aom_av1_encoder_sse2/dct_sse2.asm.o
[ 80%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/aom_subpixel_8t_sse2.asm.o
[ 80%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/aom_subpixel_bilinear_sse2.asm.o
[ 81%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/highbd_intrapred_asm_sse2.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/highbd_intrapred_asm_sse2.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/intrapred_asm_sse2.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_av1_encoder_ssse3/av1_quantize_ssse3_x86_64.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/intrapred_asm_sse2.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/inv_wht_sse2.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_sse2/inv_wht_sse2.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_ssse3/aom_subpixel_8t_ssse3.asm.o
[ 82%] Built target aom_decoder_app_util
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_ssse3/aom_subpixel_8t_ssse3.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_ssse3/aom_subpixel_bilinear_ssse3.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_common_ssse3/aom_subpixel_bilinear_ssse3.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/highbd_sad4d_sse2.asm.o
[ 82%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/highbd_sad4d_sse2.asm.o
[ 83%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/highbd_sad_sse2.asm.o
[ 83%] Building C object CMakeFiles/aom_dsp_encoder_ssse3.dir/gen_src/aom_dsp_encoder_ssse3_dummy.c.o
[ 83%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/highbd_sad_sse2.asm.o
[ 84%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/highbd_subpel_variance_impl_sse2.asm.o
[ 84%] Linking C static library libaom_dsp_encoder_ssse3.a
[ 84%] Built target aom_dsp_encoder_ssse3
[ 84%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/sad4d_sse2.asm.o
[ 84%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/highbd_variance_impl_sse2.asm.o
[ 84%] Building C object CMakeFiles/aom_dsp_common_ssse3.dir/gen_src/aom_dsp_common_ssse3_dummy.c.o
[ 84%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/highbd_subpel_variance_impl_sse2.asm.o
[ 84%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/sad_sse2.asm.o
[ 84%] Linking C static library libaom_dsp_common_ssse3.a
[ 84%] Built target aom_dsp_common_ssse3
[ 84%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/ssim_sse2_x86_64.asm.o
[ 84%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/subpel_variance_sse2.asm.o
[ 84%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/sad4d_sse2.asm.o
[ 85%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/subtract_sse2.asm.o
[ 85%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/sad_sse2.asm.o
[ 86%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_ssse3/fwd_txfm_ssse3_x86_64.asm.o
[ 87%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_sse2/subpel_variance_sse2.asm.o
[ 88%] Building ASM object /build/source/build/asm_objects/aom_dsp_encoder_ssse3/fwd_txfm_ssse3_x86_64.asm.o
[ 88%] Building C object CMakeFiles/aom_static.dir/config/aom_config.c.o
[ 88%] Building C object CMakeFiles/aom_static.dir/aom/src/aom_codec.c.o
[ 88%] Building C object CMakeFiles/aom_static.dir/aom/src/aom_integer.c.o
[ 89%] Building C object CMakeFiles/aom_static.dir/aom/src/aom_image.c.o
[ 89%] Building C object CMakeFiles/aom_static.dir/aom/src/aom_encoder.c.o
[ 89%] Building C object CMakeFiles/aom_static.dir/aom/src/aom_decoder.c.o
[ 89%] Linking C static library libaom.a
/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ar: libaom.a: error reading asm_objects/aom_dsp_encoder_sse2/sad4d_sse2.asm.o: file truncated
make[2]: *** [CMakeFiles/aom_static.dir/build.make:916: libaom.a] Error 1
make[2]: *** Deleting file 'libaom.a'
make[1]: *** [CMakeFiles/Makefile2:407: CMakeFiles/aom_static.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 89%] Building C object CMakeFiles/aom.dir/aom/src/aom_codec.c.o
[ 90%] Building C object CMakeFiles/aom.dir/config/aom_config.c.o
[ 91%] Building C object CMakeFiles/aom.dir/aom/src/aom_integer.c.o
[ 91%] Building C object CMakeFiles/aom.dir/aom/src/aom_image.c.o
[ 91%] Building C object CMakeFiles/aom.dir/aom/src/aom_encoder.c.o
[ 91%] Building C object CMakeFiles/aom.dir/aom/src/aom_decoder.c.o
[ 91%] Linking C shared library libaom.so
[ 91%] Built target aom
make: *** [Makefile:136: all] Error 2
```
