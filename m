From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libwebrtc: add wip
Date: Fri, 09 Oct 2020 00:40:25 +0000
Message-ID: <100062.patch.e7a035bccf90@nixpkgs.nixlore.dev>
In-Reply-To: <100062@nixpkgs.nixlore.dev>
References: <100062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100062/commits/e7a035bccf90510287827cf90c540951e28b1234
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-missing-uint32_t-size_t-definitions.patch | 141 ++++
 pkgs/development/libraries/libwebrtc/PKGBUILD |  85 +++
 ...c578cabf0ed12d8 repos-community-x86_64.zip | Bin 0 -> 44264 bytes
 pkgs/development/libraries/libwebrtc/args.gn  |  27 +
 .../libraries/libwebrtc/build.diff            | 139 ++++
 .../libraries/libwebrtc/default.nix           |  63 ++
 .../libraries/libwebrtc/gclient-conf          |  11 +
 .../libraries/libwebrtc/libsrtp.diff          |  14 +
 pkgs/development/libraries/libwebrtc/src.diff | 709 ++++++++++++++++++
 .../libraries/libwebrtc/third_party.diff      |  75 ++
 pkgs/top-level/all-packages.nix               |   2 +
 11 files changed, 1266 insertions(+)
 create mode 100644 pkgs/development/libraries/libwebrtc/0001-IWYU-fix-missing-uint32_t-size_t-definitions.patch
 create mode 100644 pkgs/development/libraries/libwebrtc/PKGBUILD
 create mode 100644 pkgs/development/libraries/libwebrtc/archlinux svntogit-community ab71caf0637d596b176ba854dc578cabf0ed12d8 repos-community-x86_64.zip
 create mode 100644 pkgs/development/libraries/libwebrtc/args.gn
 create mode 100644 pkgs/development/libraries/libwebrtc/build.diff
 create mode 100644 pkgs/development/libraries/libwebrtc/default.nix
 create mode 100644 pkgs/development/libraries/libwebrtc/gclient-conf
 create mode 100644 pkgs/development/libraries/libwebrtc/libsrtp.diff
 create mode 100644 pkgs/development/libraries/libwebrtc/src.diff
 create mode 100644 pkgs/development/libraries/libwebrtc/third_party.diff

diff --git a/pkgs/development/libraries/libwebrtc/0001-IWYU-fix-missing-uint32_t-size_t-definitions.patch b/pkgs/development/libraries/libwebrtc/0001-IWYU-fix-missing-uint32_t-size_t-definitions.patch
new file mode 100644
index 000000000000..145febb48ee0
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/0001-IWYU-fix-missing-uint32_t-size_t-definitions.patch
@@ -0,0 +1,141 @@
+From 0e7b7af7fbf86732dd64888f260a5df0335c695a Mon Sep 17 00:00:00 2001
+From: Jiachen YANG <farseerfc@gmail.com>
+Date: Fri, 21 Aug 2020 09:11:29 +0900
+Subject: [PATCH] IWYU fix missing uint32_t size_t definitions
+
+---
+ call/rtx_receive_stream.h                                      | 1 +
+ common_video/h264/h264_common.h                                | 1 +
+ common_video/h264/pps_parser.h                                 | 1 +
+ common_video/h264/prefix_parser.h                              | 1 +
+ common_video/h264/sps_parser.h                                 | 1 +
+ common_video/h265/h265_common.h                                | 1 +
+ common_video/h265/h265_pps_parser.h                            | 1 +
+ modules/audio_processing/aec3/clockdrift_detector.h            | 1 +
+ modules/congestion_controller/rtp/transport_feedback_demuxer.h | 1 +
+ modules/rtp_rtcp/source/receive_statistics_impl.h              | 1 +
+ 10 files changed, 10 insertions(+)
+
+diff --git a/call/rtx_receive_stream.h b/call/rtx_receive_stream.h
+index 8ffa4400a9..66cc46dc09 100644
+--- a/call/rtx_receive_stream.h
++++ b/call/rtx_receive_stream.h
+@@ -12,6 +12,7 @@
+ #define CALL_RTX_RECEIVE_STREAM_H_
+ 
+ #include <map>
++#include <stdint.h>
+ 
+ #include "call/rtp_packet_sink_interface.h"
+ 
+diff --git a/common_video/h264/h264_common.h b/common_video/h264/h264_common.h
+index 0b1843ee38..e0f10432af 100644
+--- a/common_video/h264/h264_common.h
++++ b/common_video/h264/h264_common.h
+@@ -14,6 +14,7 @@
+ #include <stddef.h>
+ #include <stdint.h>
+ 
++#include <stdint.h>
+ #include <vector>
+ 
+ #include "rtc_base/buffer.h"
+diff --git a/common_video/h264/pps_parser.h b/common_video/h264/pps_parser.h
+index d6c31b0688..43acb66c15 100644
+--- a/common_video/h264/pps_parser.h
++++ b/common_video/h264/pps_parser.h
+@@ -10,6 +10,7 @@
+ 
+ #ifndef COMMON_VIDEO_H264_PPS_PARSER_H_
+ #define COMMON_VIDEO_H264_PPS_PARSER_H_
++#include <stdint.h>
+ 
+ #include "absl/types/optional.h"
+ 
+diff --git a/common_video/h264/prefix_parser.h b/common_video/h264/prefix_parser.h
+index 9298eb4276..486a591d87 100644
+--- a/common_video/h264/prefix_parser.h
++++ b/common_video/h264/prefix_parser.h
+@@ -10,6 +10,7 @@
+ 
+ #ifndef COMMON_VIDEO_H264_PREFIX_PARSER_H_
+ #define COMMON_VIDEO_H264_PREFIX_PARSER_H_
++#include <stdint.h>
+ 
+ #include "absl/types/optional.h"
+ 
+diff --git a/common_video/h264/sps_parser.h b/common_video/h264/sps_parser.h
+index 76e627d27a..376b52852e 100644
+--- a/common_video/h264/sps_parser.h
++++ b/common_video/h264/sps_parser.h
+@@ -10,6 +10,7 @@
+ 
+ #ifndef COMMON_VIDEO_H264_SPS_PARSER_H_
+ #define COMMON_VIDEO_H264_SPS_PARSER_H_
++#include <stdint.h>
+ 
+ #include "absl/types/optional.h"
+ 
+diff --git a/common_video/h265/h265_common.h b/common_video/h265/h265_common.h
+index a829195a10..d2d93fb89e 100644
+--- a/common_video/h265/h265_common.h
++++ b/common_video/h265/h265_common.h
+@@ -14,6 +14,7 @@
+ #include <memory>
+ #include <vector>
+ 
++#include <stdint.h>
+ #include "rtc_base/buffer.h"
+ 
+ namespace webrtc {
+diff --git a/common_video/h265/h265_pps_parser.h b/common_video/h265/h265_pps_parser.h
+index 28c95ea9bc..a923b2b334 100644
+--- a/common_video/h265/h265_pps_parser.h
++++ b/common_video/h265/h265_pps_parser.h
+@@ -10,6 +10,7 @@
+ 
+ #ifndef COMMON_VIDEO_H265_PPS_PARSER_H_
+ #define COMMON_VIDEO_H265_PPS_PARSER_H_
++#include <stdint.h>
+ 
+ #include "absl/types/optional.h"
+ 
+diff --git a/modules/audio_processing/aec3/clockdrift_detector.h b/modules/audio_processing/aec3/clockdrift_detector.h
+index 22528c9489..69e624e8b1 100644
+--- a/modules/audio_processing/aec3/clockdrift_detector.h
++++ b/modules/audio_processing/aec3/clockdrift_detector.h
+@@ -12,6 +12,7 @@
+ #define MODULES_AUDIO_PROCESSING_AEC3_CLOCKDRIFT_DETECTOR_H_
+ 
+ #include <array>
++#include <cstddef>
+ 
+ namespace webrtc {
+ 
+diff --git a/modules/congestion_controller/rtp/transport_feedback_demuxer.h b/modules/congestion_controller/rtp/transport_feedback_demuxer.h
+index bcd25d5835..c7cede7ac3 100644
+--- a/modules/congestion_controller/rtp/transport_feedback_demuxer.h
++++ b/modules/congestion_controller/rtp/transport_feedback_demuxer.h
+@@ -10,6 +10,7 @@
+ #ifndef MODULES_CONGESTION_CONTROLLER_RTP_TRANSPORT_FEEDBACK_DEMUXER_H_
+ #define MODULES_CONGESTION_CONTROLLER_RTP_TRANSPORT_FEEDBACK_DEMUXER_H_
+ 
++#include <stdint.h>
+ #include <map>
+ #include <utility>
+ #include <vector>
+diff --git a/modules/rtp_rtcp/source/receive_statistics_impl.h b/modules/rtp_rtcp/source/receive_statistics_impl.h
+index e352ae8787..363dd9272a 100644
+--- a/modules/rtp_rtcp/source/receive_statistics_impl.h
++++ b/modules/rtp_rtcp/source/receive_statistics_impl.h
+@@ -14,6 +14,7 @@
+ #include <algorithm>
+ #include <map>
+ #include <vector>
++#include <stdint.h>
+ 
+ #include "absl/types/optional.h"
+ #include "modules/include/module_common_types_public.h"
+-- 
+2.28.0
+
diff --git a/pkgs/development/libraries/libwebrtc/PKGBUILD b/pkgs/development/libraries/libwebrtc/PKGBUILD
new file mode 100644
index 000000000000..2c99dd8406a2
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/PKGBUILD
@@ -0,0 +1,85 @@
+# Maintainer: Frederik Schwan <freswa at archlinux dot org>
+
+pkgname=libwebrtc
+_commit=18721df
+pkgver=83.git1.${_commit}
+pkgrel=2
+pkgdesc='WebRTC library - static linked'
+arch=('x86_64')
+url='https://webrtc.org/?hl=de'
+license=('custom:BSD')
+makedepends=('git' 'gn' 'ninja' 'unzip' 'python2' 'python' 'libxrandr' 'libxcomposite' 'openssl' 'glibc' 'ffmpeg' 'libva')
+options=('staticlibs')
+source=("webrtc_src::git+https://github.com/open-webrtc-toolkit/owt-deps-webrtc.git#commit=${_commit}"
+        'https://storage.googleapis.com/chrome-infra/depot_tools.zip'
+        gclient-conf
+        args.gn
+        src.diff
+        build.diff
+        third_party.diff
+        libsrtp.diff
+        0001-IWYU-fix-missing-uint32_t-size_t-definitions.patch)
+noextract=('depot_tools.zip')
+b2sums=('SKIP'
+        'f903724dcb80904aeb85c4ba4d4140916b96e278efcba52a28c76db093801850d8d74d34c63b78374ed2f18fa8d5f649cb6fdf6879939b58142e8382bcdd77b4'
+        '25ab3e116e2f241219fe31e96166e009a233813417c6901ed3ff0cafcdc7b6bff17ae284167164028203e4a5e94548deff3e4bad00aff6c8286bd7d63cb9cdb2'
+        '3c20948f295d58df70a3b579ad33c5d92b9bb140b0a01bbb59e3157e07944978a10396c112c99fe28d57997e223eb4adebde31f41d995f47c14107bc52d443a8'
+        '923a626e69c819e550e1681257e1fb0c5c2a64160b13bd5d5a322125cba58020ba84330c8056d94a23175090055686916860d083adea08f8c8bff9e5e0ebbe01'
+        'f8af81b249989296402e8ab9fa999559b8c9e18ac78c64766554db44289fe16778795a7ce4cd902b13f6ee9aa4866e8ae112af617a32f069674eec659c84a54a'
+        'c8cbe2395066cdb639fd9cc8242ae345e4d4e2dabb3803397f162b26a0dfd170ddb888474e85c65fd2142a3462c984164fac0bc061f163128aad92d350be26ab'
+        'fb6d9de8c49667e3726f255aabe8840a60e73d0d3a2ea5fd539580cc7aa734a2486267b00a236e0114adfd852a0710833b729c153761097668fdf7f6d755de94'
+        '06bb59cb637bd896d4ee719023adb7d3595e4884c9c697b44796a88aaf575bd6bd898e2be594e007b6dcce6f5d5956dd0498ef5a611d401a075a5abb4dea2a92')
+
+prepare() {
+  mv webrtc_src src
+  unzip depot_tools.zip -d depot_tools
+  mv gclient-conf .gclient
+  DEPOT_TOOLS_UPDATE=0 "${srcdir}"/depot_tools/gclient sync --no-history
+  cd src
+  patch -Np1 < "${srcdir}"/src.diff
+  patch -Np1 < "${srcdir}"/0001-IWYU-fix-missing-uint32_t-size_t-definitions.patch
+  cd build
+  patch -Np1 < "${srcdir}"/build.diff
+  cd ../third_party
+  patch -Np1 < "${srcdir}"/third_party.diff
+  cd libsrtp
+  patch -Np1 < "${srcdir}"/libsrtp.diff
+
+  cd ../..
+  mkdir out/Release
+  cp "${srcdir}"/args.gn out/Release/args.gn
+
+  gn gen out/Release
+}
+
+build() {
+  cd src
+  
+  ninja -C out/Release webrtc
+}
+
+package() {
+  install -Dm644 -t "${pkgdir}"/usr/lib/ "${srcdir}"/src/out/Release/obj/${pkgname}.a
+  install -Dm644 -t "${pkgdir}"/usr/share/licenses/libwebrtc/ "${srcdir}"/src/LICENSE
+  mkdir -p "${pkgdir}"/usr/include/libwebrtc
+  cd src
+  shopt -s globstar
+  for i in ./**/*.h;do
+    if [[ $i =~ "./test/" || $i =~ "./build/" || $i =~ "./third_party/" ]]; then
+        continue
+    fi
+    install -Dm644 -t ${pkgdir}/usr/include/libwebrtc/$(dirname $i) $i
+  done
+  for i in third_party/abseil-cpp/**/*.h; do
+    if [[ $i =~ "/test/" || $i =~ "/build/" ]]; then
+        continue
+    fi
+    install -Dm644 -t ${pkgdir}/usr/include/libwebrtc/$(dirname $i) $i
+  done
+  for i in third_party/libyuv/**/*.h; do
+    if [[ $i =~ "/test/" || $i =~ "/build/" ]]; then
+        continue
+    fi
+    install -Dm644 -t ${pkgdir}/usr/include/libwebrtc/$(dirname $i) $i
+  done
+}
diff --git a/pkgs/development/libraries/libwebrtc/archlinux svntogit-community ab71caf0637d596b176ba854dc578cabf0ed12d8 repos-community-x86_64.zip b/pkgs/development/libraries/libwebrtc/archlinux svntogit-community ab71caf0637d596b176ba854dc578cabf0ed12d8 repos-community-x86_64.zip
new file mode 100644
index 0000000000000000000000000000000000000000..e6fc66a51d21ecaa789db88817b1622941a9856d
GIT binary patch
literal 44264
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

literal 0
HcmV?d00001

diff --git a/pkgs/development/libraries/libwebrtc/args.gn b/pkgs/development/libraries/libwebrtc/args.gn
new file mode 100644
index 000000000000..33d1ad28c474
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/args.gn
@@ -0,0 +1,27 @@
+host_cpu="x64"
+target_os="linux"
+is_component_build=false
+is_debug=false
+is_clang=false
+proprietary_codecs=true
+use_custom_libcxx=false
+use_system_libjpeg=false
+use_rtti=true
+use_gold=false
+use_sysroot=false
+linux_use_bundled_binutils=false
+enable_dsyms=true
+rtc_include_tests=false
+rtc_build_examples=false
+rtc_build_tools=false
+rtc_build_opus=false
+rtc_build_ssl=false
+rtc_ssl_root="/usr/include"
+rtc_ssl_libs=["ssl","crypto"]
+rtc_builtin_ssl_root_certificates=true
+rtc_build_ffmpeg=false
+rtc_ffmpeg_root="/usr/include"
+rtc_ffmpeg_libs=["avcodec","swscale","swresample","avutil"]
+rtc_opus_root="/usr/include/opus"
+rtc_enable_protobuf=false
+treat_warnings_as_errors=false
diff --git a/pkgs/development/libraries/libwebrtc/build.diff b/pkgs/development/libraries/libwebrtc/build.diff
new file mode 100644
index 000000000000..14d83b2439b1
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/build.diff
@@ -0,0 +1,139 @@
+diff --git a/config/c++/c++.gni b/config/c++/c++.gni
+index 5ced459..db1b27c 100644
+--- a/config/c++/c++.gni
++++ b/config/c++/c++.gni
+@@ -11,7 +11,7 @@ declare_args() {
+   # Don't check in changes that set this to false for more platforms; doing so
+   # is not supported.
+   use_custom_libcxx =
+-      is_fuchsia || is_android || is_mac || (is_ios && !use_xcode_clang) ||
++      is_fuchsia || is_android || (is_mac && !use_xcode_clang) || (is_ios && !use_xcode_clang) ||
+       (is_win && is_clang) ||
+       (is_linux &&
+        (!is_chromeos || default_toolchain != "//build/toolchain/cros:target"))
+diff --git a/config/compiler/BUILD.gn b/config/compiler/BUILD.gn
+index 3d5e4de..1ebe692 100644
+--- a/config/compiler/BUILD.gn
++++ b/config/compiler/BUILD.gn
+@@ -535,7 +535,7 @@ config("compiler") {
+       # Override Chromium's default for projects that wish to stay on C++11.
+       cflags_cc += [ "-std=${standard_prefix}++11" ]
+     } else {
+-      cflags_cc += [ "-std=${standard_prefix}++14" ]
++      cflags_cc += [ "-std=${standard_prefix}++17" ]
+     }
+   } else if (!is_win && !is_nacl) {
+     if (target_os == "android") {
+@@ -1379,6 +1379,8 @@ config("default_warnings") {
+ 
+       "/wd4715",  # 'function' : not all control paths return a value'
+                   # MSVC does not analyze switch (enum) for completeness.
++
++      "/wd4018",  # signed/unsigned mismatch in h265 codec.
+     ]
+ 
+     cflags_cc += [
+@@ -1480,6 +1482,7 @@ config("default_warnings") {
+       cflags += [
+         # TODO(thakis): https://crbug.com/604888
+         "-Wno-undefined-var-template",
++        "-Wno-deprecated-declarations", # 'OSAtomicCompareAndSwap32Barrier' is deprecated: first deprecated in macOS 10.12
+       ]
+ 
+       if (is_win) {
+@@ -1488,7 +1491,7 @@ config("default_warnings") {
+         cflags += [ "-Wno-nonportable-include-path" ]
+       }
+ 
+-      if (current_toolchain == host_toolchain || !use_xcode_clang) {
++      if (current_toolchain == host_toolchain && !use_xcode_clang) {
+         # Flags NaCl (Clang 3.7) and Xcode 9.2 (Clang clang-900.0.39.2) do not
+         # recognize.
+         cflags += [
+@@ -1528,6 +1531,25 @@ config("default_warnings") {
+         ]
+       }
+     }
++  } else if (!is_win) {
++    cflags += [
++      "-Wno-attributes",
++      "-Wno-address",
++      "-Wno-nonnull-compare",
++      "-Wno-return-type",
++      "-Wno-dangling-else",
++      "-Wno-sequence-point",
++      "-Wno-sign-compare",
++      "-Wno-unused-but-set-variable",
++      "-Wno-int-in-bool-context",
++      "-Wno-unused-function",
++      "-Wno-parentheses",
++    ]
++    cflags_cc += [
++      "-Wno-subobject-linkage",
++      "-Wno-register",
++      "-Wno-array-bounds", # array subscript 18446744073709551615 is above array bounds of ‘const webrtc::SpatialLayer [5]’ `codec.spatialLayers[num_active_layers - 1].minBitrate);`
++    ]
+   }
+ }
+ 
+@@ -1660,7 +1682,7 @@ config("no_chromium_code") {
+       # suppressing them individually, we just blanket suppress them here.
+       "-Wno-unused-variable",
+     ]
+-    if (!is_nacl && (current_toolchain == host_toolchain || !use_xcode_clang)) {
++    if (!is_nacl && (current_toolchain == host_toolchain && !use_xcode_clang)) {
+       cflags += [
+         # TODO(https://crbug.com/1031169): Clean up and enable.
+         "-Wno-misleading-indentation",
+diff --git a/config/gcc/BUILD.gn b/config/gcc/BUILD.gn
+index 747245f..6e35afb 100644
+--- a/config/gcc/BUILD.gn
++++ b/config/gcc/BUILD.gn
+@@ -91,7 +91,8 @@ if (is_component_build && !is_android) {
+ # Settings for executables.
+ config("executable_config") {
+   configs = executable_and_shared_library_configs_
+-  ldflags = [ "-pie" ]
++  # ldflags = [ "-pie" ]
++  ldflags = []
+   if (is_android) {
+     ldflags += [
+       "-Bdynamic",
+diff --git a/config/linux/gtk/gtk.gni b/config/linux/gtk/gtk.gni
+index 0a3f35d..b23571a 100644
+--- a/config/linux/gtk/gtk.gni
++++ b/config/linux/gtk/gtk.gni
+@@ -12,4 +12,4 @@ declare_args() {
+   gtk_version = 3
+ }
+ 
+-assert(gtk_version >= 3 && gtk_version <= 4)
++assert(gtk_version >= 2 && gtk_version <= 4)
+diff --git a/toolchain/mac/BUILD.gn b/toolchain/mac/BUILD.gn
+index 08b17ff..7661885 100644
+--- a/toolchain/mac/BUILD.gn
++++ b/toolchain/mac/BUILD.gn
+@@ -86,7 +86,7 @@ template("mac_toolchain") {
+ 
+     # Supports building with the version of clang shipped with Xcode when
+     # targeting iOS by not respecting clang_base_path.
+-    if (toolchain_args.current_os == "ios" && use_xcode_clang) {
++    if (use_xcode_clang) {
+       prefix = ""
+     } else {
+       prefix = rebase_path("$clang_base_path/bin/", root_build_dir)
+diff --git a/toolchain/toolchain.gni b/toolchain/toolchain.gni
+index 552ceb6..71f2f64 100644
+--- a/toolchain/toolchain.gni
++++ b/toolchain/toolchain.gni
+@@ -45,8 +45,8 @@ declare_args() {
+ # Check target_os here instead of is_ios as this file is loaded for secondary
+ # toolchain (host toolchain in particular) but the argument is the same for
+ # all toolchains.
+-assert(!use_xcode_clang || target_os == "ios",
+-       "Using Xcode's clang is only supported in iOS builds")
++# assert(!use_xcode_clang || target_os == "ios",
++#        "Using Xcode's clang is only supported in iOS builds")
+ 
+ # Extension for shared library files (including leading dot).
+ if (is_mac || is_ios) {
diff --git a/pkgs/development/libraries/libwebrtc/default.nix b/pkgs/development/libraries/libwebrtc/default.nix
new file mode 100644
index 000000000000..9d20a00537a3
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, fetchFromGitHub
+, ffmpeg
+, libva
+, openssl
+, xorg
+, python3
+, ninja
+, unzip
+, fetchurl
+, gn
+, git
+}:
+
+let
+  depot_tools = fetchurl {
+    url = "https://storage.googleapis.com/chrome-infra/depot_tools.zip";
+    sha256 =  "0msa9fphf1shw23mrapwhzp4g76mrqic76qhjsb93ccc7czi7gmh";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "libwebrtc";
+  version = "83.git1.18721df";
+    
+  src = fetchFromGitHub {
+    owner = "open-webrtc-toolkit";
+    repo = "owt-deps-webrtc";
+    rev = "18721dffbee8b3d946ddbccabb8d636de7e8f197"; # 83-sdk?
+    sha256 = "13hzvk4p69xlvyyxn6vwycrsi9a7nr0gnj5na2dcvjcg6ws3zfz9";
+  };
+
+  buildInputs = [
+    ffmpeg
+    libva
+    xorg.libXcomposite
+    xorg.libXrandr
+    openssl
+  ];
+
+  nativeBuildInputs = [
+    python3
+    ninja
+    unzip
+    gn
+    git
+  ];
+  
+  configurePhase = ''
+    pushd ..
+    ls
+    unzip ${depot_tools} -d depot_tools
+    patchShebangs depot_tools
+    cp ${./gclient-conf} .gclient
+    VPYTHON_BYPASS="manually managed python not supported by chrome operations" DEPOT_TOOLS_UPDATE=0 depot_tools/gclient sync --no-history
+    popd
+    mkdir -p out/Release
+    cp ${./args.gn} out/Release/args.gn
+  '';
+
+  buildPhase = ''
+    gn gen out/Release
+  '';
+}
diff --git a/pkgs/development/libraries/libwebrtc/gclient-conf b/pkgs/development/libraries/libwebrtc/gclient-conf
new file mode 100644
index 000000000000..8e0a1e92137e
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/gclient-conf
@@ -0,0 +1,11 @@
+solutions = [
+  {
+     "managed": False,
+     "name": "source",
+     "url": "https://github.com/open-webrtc-toolkit/owt-deps-webrtc.git",
+     "custom_deps": {},
+     "deps_file": "DEPS",
+     "safesync_url": "",
+  },
+]
+target_os = []
diff --git a/pkgs/development/libraries/libwebrtc/libsrtp.diff b/pkgs/development/libraries/libwebrtc/libsrtp.diff
new file mode 100644
index 000000000000..b5c38b41a353
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/libsrtp.diff
@@ -0,0 +1,14 @@
+diff --git a/BUILD.gn b/BUILD.gn
+index 6359585..0c9d2ff 100644
+--- a/BUILD.gn
++++ b/BUILD.gn
+@@ -114,9 +115,6 @@ static_library("libsrtp") {
+     "srtp/ekt.c",
+     "srtp/srtp.c",
+   ]
+-  public_deps = [
+-    "//third_party/boringssl:boringssl",
+-  ]
+ }
+ 
+ if (build_libsrtp_tests) {
diff --git a/pkgs/development/libraries/libwebrtc/src.diff b/pkgs/development/libraries/libwebrtc/src.diff
new file mode 100644
index 000000000000..954a8a551e46
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/src.diff
@@ -0,0 +1,709 @@
+diff --git a/BUILD.gn b/BUILD.gn
+index 5fe6f84..719626d 100644
+--- a/BUILD.gn
++++ b/BUILD.gn
+@@ -335,7 +335,7 @@ config("common_config") {
+         "-Wnon-virtual-dtor",
+ 
+         # This is enabled for clang; enable for gcc as well.
+-        "-Woverloaded-virtual",
++        # "-Woverloaded-virtual", # a lot of such errors when compiling with g++.
+       ]
+     }
+ 
+@@ -445,9 +445,9 @@ if (!build_with_chromium) {
+       ":webrtc_lib_link_test",
+     ]
+ 
+-    if (build_with_owt) {
+-      visibility += [ "//talk/owt" ]
+-    }
++    # if (build_with_owt) {
++    #   visibility += [ "//talk/owt" ]
++    # }
+     sources = []
+     complete_static_lib = true
+     suppressed_configs += [ "//build/config/compiler:thin_archive" ]
+diff --git a/api/test/video/BUILD.gn b/api/test/video/BUILD.gn
+index 4ebb0c9..a4a0d7b 100644
+--- a/api/test/video/BUILD.gn
++++ b/api/test/video/BUILD.gn
+@@ -8,7 +8,7 @@
+ 
+ import("../../../webrtc.gni")
+ 
+-rtc_library("function_video_factory") {
++rtc_source_set("function_video_factory") {
+   visibility = [ "*" ]
+   testonly = true
+   public = [
+diff --git a/audio/utility/channel_mixer.cc b/audio/utility/channel_mixer.cc
+index 8867a3e..4bd3662 100644
+--- a/audio/utility/channel_mixer.cc
++++ b/audio/utility/channel_mixer.cc
+@@ -10,6 +10,8 @@
+ 
+ #include "audio/utility/channel_mixer.h"
+ 
++#include <cstring> // fix build with -std=gnu++17
++
+ #include "audio/utility/channel_mixing_matrix.h"
+ #include "rtc_base/checks.h"
+ #include "rtc_base/logging.h"
+diff --git a/build_overrides/build.gni b/build_overrides/build.gni
+index 6025cdd..a9f63f0 100644
+--- a/build_overrides/build.gni
++++ b/build_overrides/build.gni
+@@ -16,6 +16,8 @@ linux_use_bundled_binutils_override = true
+ # only needed to support both WebRTC standalone and Chromium builds.
+ build_with_chromium = false
+ 
++build_with_owt = false
++
+ # Use our own suppressions files.
+ asan_suppressions_file = "//build/sanitizers/asan_suppressions.cc"
+ lsan_suppressions_file = "//tools_webrtc/sanitizers/lsan_suppressions_webrtc.cc"
+@@ -35,7 +37,7 @@ lint_suppressions_file = "//tools_webrtc/android/suppressions.xml"
+ # so we just ignore that assert. See https://crbug.com/648948 for more info.
+ ignore_elf32_limitations = true
+ 
+-if (is_win || is_ios || is_android) {
++if (is_win || is_ios || is_android || is_mac || is_linux) {
+   rtc_use_h265 = true
+ } else {
+   rtc_use_h265 = false
+diff --git a/examples/BUILD.gn b/examples/BUILD.gn
+index 4fd2d70..217f520 100644
+--- a/examples/BUILD.gn
++++ b/examples/BUILD.gn
+@@ -232,7 +232,7 @@ if (is_ios || (is_mac && target_cpu != "x86")) {
+       # iOS must use WebRTC.framework which is dynamically linked.
+       deps = [ "../sdk:framework_objc+link" ]
+     } else {
+-      deps = [ "../sdk:mac_framework_objc+link" ]
++      deps = [ "../sdk:mac_framework_objc_static" ]
+     }
+   }
+ 
+@@ -301,7 +301,7 @@ if (is_ios || (is_mac && target_cpu != "x86")) {
+         "../sdk:ios_framework_bundle",
+       ]
+     } else {
+-      deps += [ "../sdk:mac_framework_objc+link" ]
++      deps += [ "../sdk:mac_framework_objc_static" ]
+     }
+     libs = [
+       "CoreMedia.framework",
+@@ -528,7 +528,7 @@ if (is_ios || (is_mac && target_cpu != "x86")) {
+       deps = [
+         ":apprtc_common",
+         ":apprtc_signaling",
+-        "../sdk:mac_framework_objc+link",
++        "../sdk:mac_framework_objc_static",
+       ]
+     }
+ 
+@@ -551,8 +551,8 @@ if (is_ios || (is_mac && target_cpu != "x86")) {
+ 
+       deps = [
+         ":AppRTCMobile_lib",
+-        "../sdk:mac_framework_bundle",
+-        "../sdk:mac_framework_objc+link",
++        # "../sdk:mac_framework_bundle",
++        "../sdk:mac_framework_objc_static",
+       ]
+     }
+   }
+diff --git a/modules/audio_coding/BUILD.gn b/modules/audio_coding/BUILD.gn
+index ceee0c0..8c4f00d 100644
+--- a/modules/audio_coding/BUILD.gn
++++ b/modules/audio_coding/BUILD.gn
+@@ -763,6 +763,8 @@ rtc_library("webrtc_opus") {
+     public_deps += [ rtc_opus_dir ]  # no-presubmit-check TODO(webrtc:8603)
+   } else if (build_with_mozilla) {
+     include_dirs = [ "/media/libopus/include" ]
++  } else {
++    public_configs = [ "../../rtc_base:external_opus_library" ]
+   }
+ }
+ 
+@@ -801,6 +803,8 @@ rtc_library("webrtc_multiopus") {
+     public_deps += [ rtc_opus_dir ]
+   } else if (build_with_mozilla) {
+     include_dirs = [ "/media/libopus/include" ]
++  } else {
++    public_configs = [ "../../rtc_base:external_opus_library" ]
+   }
+ }
+ 
+@@ -818,6 +822,8 @@ rtc_library("webrtc_opus_wrapper") {
+     public_deps = [ rtc_opus_dir ]  # no-presubmit-check TODO(webrtc:8603)
+   } else if (build_with_mozilla) {
+     include_dirs = [ getenv("DIST") + "/include/opus" ]
++  } else {
++    public_configs = [ "../../rtc_base:external_opus_library" ]
+   }
+ 
+   deps = [
+diff --git a/modules/audio_device/audio_device_buffer.cc b/modules/audio_device/audio_device_buffer.cc
+index 336846e..f0c388b 100644
+--- a/modules/audio_device/audio_device_buffer.cc
++++ b/modules/audio_device/audio_device_buffer.cc
+@@ -456,7 +456,7 @@ void AudioDeviceBuffer::LogStats(LogState state) {
+   }
+   last_stats_ = stats;
+ 
+-  int64_t time_to_wait_ms = next_callback_time - rtc::TimeMillis();
++  int64_t time_to_wait_ms = std::max(next_callback_time - rtc::TimeMillis(), int64_t(1));
+   RTC_DCHECK_GT(time_to_wait_ms, 0) << "Invalid timer interval";
+ 
+   // Keep posting new (delayed) tasks until state is changed to kLogStop.
+diff --git a/modules/audio_processing/aec3/reverb_model_estimator.h b/modules/audio_processing/aec3/reverb_model_estimator.h
+index 3b9971a..efc2912 100644
+--- a/modules/audio_processing/aec3/reverb_model_estimator.h
++++ b/modules/audio_processing/aec3/reverb_model_estimator.h
+@@ -13,6 +13,7 @@
+ 
+ #include <array>
+ #include <vector>
++#include <memory> // fix build with -std=gnu++17
+ 
+ #include "absl/types/optional.h"
+ #include "api/array_view.h"
+diff --git a/modules/utility/BUILD.gn b/modules/utility/BUILD.gn
+index 8710ed4..2a8fa4e 100644
+--- a/modules/utility/BUILD.gn
++++ b/modules/utility/BUILD.gn
+@@ -40,7 +40,7 @@ rtc_library("utility") {
+   ]
+ }
+ 
+-rtc_library("mock_process_thread") {
++rtc_source_set("mock_process_thread") {
+   testonly = true
+   visibility = [ "*" ]
+   sources = [ "include/mock/mock_process_thread.h" ]
+diff --git a/modules/video_coding/BUILD.gn b/modules/video_coding/BUILD.gn
+index 2f9d257..65130a8 100644
+--- a/modules/video_coding/BUILD.gn
++++ b/modules/video_coding/BUILD.gn
+@@ -370,10 +370,13 @@ rtc_library("webrtc_h264") {
+   ]
+ 
+   if (rtc_use_h264) {
+-    deps += [
+-      "//third_party/ffmpeg",
+-      "//third_party/openh264:encoder",
+-    ]
++    deps += [ "//third_party/openh264:encoder" ]
++    if (rtc_build_ffmpeg) {
++      deps += [ "//third_party/ffmpeg" ]
++    } else {
++      configs += [ "../../rtc_base:external_ffmpeg_library" ]
++      all_dependent_configs = [ "../../rtc_base:external_ffmpeg_linking" ]
++    }
+     if (!build_with_mozilla) {
+       deps += [ "../../media:rtc_media_base" ]
+     }
+diff --git a/modules/video_coding/codecs/h264/h264_color_space.h b/modules/video_coding/codecs/h264/h264_color_space.h
+index aec76ef..918ea26 100644
+--- a/modules/video_coding/codecs/h264/h264_color_space.h
++++ b/modules/video_coding/codecs/h264/h264_color_space.h
+@@ -19,7 +19,7 @@
+ #include "api/video/color_space.h"
+ 
+ extern "C" {
+-#include "third_party/ffmpeg/libavcodec/avcodec.h"
++#include <libavcodec/avcodec.h>
+ }  // extern "C"
+ 
+ namespace webrtc {
+diff --git a/modules/video_coding/codecs/h264/h264_decoder_impl.cc b/modules/video_coding/codecs/h264/h264_decoder_impl.cc
+index 6725a3b..a7e837c 100644
+--- a/modules/video_coding/codecs/h264/h264_decoder_impl.cc
++++ b/modules/video_coding/codecs/h264/h264_decoder_impl.cc
+@@ -21,9 +21,9 @@
+ #include <memory>
+ 
+ extern "C" {
+-#include "third_party/ffmpeg/libavcodec/avcodec.h"
+-#include "third_party/ffmpeg/libavformat/avformat.h"
+-#include "third_party/ffmpeg/libavutil/imgutils.h"
++#include <libavcodec/avcodec.h>
++#include <libavformat/avformat.h>
++#include <libavutil/imgutils.h>
+ }  // extern "C"
+ 
+ #include "api/video/color_space.h"
+diff --git a/modules/video_coding/codecs/h264/h264_decoder_impl.h b/modules/video_coding/codecs/h264/h264_decoder_impl.h
+index 80892de..70f34fb 100644
+--- a/modules/video_coding/codecs/h264/h264_decoder_impl.h
++++ b/modules/video_coding/codecs/h264/h264_decoder_impl.h
+@@ -36,7 +36,7 @@
+ // passed to ffmpeg.
+ 
+ extern "C" {
+-#include "third_party/ffmpeg/libavcodec/avcodec.h"
++#include <libavcodec/avcodec.h>
+ }  // extern "C"
+ 
+ #include "common_video/h264/h264_bitstream_parser.h"
+diff --git a/modules/video_coding/utility/ivf_file_reader.cc b/modules/video_coding/utility/ivf_file_reader.cc
+index 9667bb7..6fe4e88 100644
+--- a/modules/video_coding/utility/ivf_file_reader.cc
++++ b/modules/video_coding/utility/ivf_file_reader.cc
+@@ -12,6 +12,7 @@
+ 
+ #include <string>
+ #include <vector>
++#include <cstring> // fix build with -std=gnu++17
+ 
+ #include "api/video_codecs/video_codec.h"
+ #include "modules/rtp_rtcp/source/byte_io.h"
+diff --git a/p2p/BUILD.gn b/p2p/BUILD.gn
+index ae49deb..af19241 100644
+--- a/p2p/BUILD.gn
++++ b/p2p/BUILD.gn
+@@ -118,7 +118,7 @@ rtc_library("rtc_p2p") {
+ }
+ 
+ if (rtc_include_tests) {
+-  rtc_library("fake_ice_transport") {
++  rtc_source_set("fake_ice_transport") {
+     testonly = true
+     visibility = [ "*" ]
+     sources = [ "base/fake_ice_transport.h" ]
+@@ -132,7 +132,7 @@ if (rtc_include_tests) {
+     ]
+   }
+ 
+-  rtc_library("fake_port_allocator") {
++  rtc_source_set("fake_port_allocator") {
+     testonly = true
+     visibility = [ "*" ]
+     sources = [ "base/fake_port_allocator.h" ]
+diff --git a/p2p/base/basic_ice_controller.cc b/p2p/base/basic_ice_controller.cc
+index aa20025..506bf5c 100644
+--- a/p2p/base/basic_ice_controller.cc
++++ b/p2p/base/basic_ice_controller.cc
+@@ -195,7 +195,7 @@ const Connection* BasicIceController::FindNextPingableConnection() {
+         if (conn1 == conn2) {
+           return false;
+         }
+-        return MorePingable(conn1, conn2) == conn2;
++        return MorePingable(std::min(conn1, conn2), std::max(conn1, conn2)) == conn2;
+       });
+   if (iter != pingable_connections.end()) {
+     return *iter;
+diff --git a/rtc_base/BUILD.gn b/rtc_base/BUILD.gn
+index d078482..a1bb711 100644
+--- a/rtc_base/BUILD.gn
++++ b/rtc_base/BUILD.gn
+@@ -24,6 +24,35 @@ if (!rtc_build_ssl) {
+     assert(rtc_ssl_root != "",
+            "You must specify rtc_ssl_root when rtc_build_ssl==0.")
+     include_dirs = [ rtc_ssl_root ]
++    libs = rtc_ssl_libs
++  }
++}
++
++if (!rtc_build_ffmpeg) {
++  config("external_ffmpeg_linking") {
++    if (is_win && !is_clang) {
++      ldflags = [
++        "/NODEFAULTLIB:LIBCMT",
++
++        # libavcodec.a(me_cmp.o) : warning LNK4078: multiple '.rodata' sections found with different attributes (60500020)
++        "/ignore:4078",
++      ]
++    }
++  }
++  config("external_ffmpeg_library") {
++    assert(rtc_ffmpeg_root != "",
++           "You must specify rtc_ffmpeg_root when rtc_build_ffmpeg==0.")
++    include_dirs = [ rtc_ffmpeg_root ]
++    libs = rtc_ffmpeg_libs
++  }
++}
++
++if (!rtc_build_opus) {
++  config("external_opus_library") {
++    assert(rtc_opus_root != "",
++           "You must specify rtc_opus_root when rtc_build_opus==0.")
++    include_dirs = [ rtc_opus_root ]
++    libs = rtc_opus_libs
+   }
+ }
+ 
+@@ -1326,7 +1355,7 @@ if (rtc_include_tests) {
+         "win32_window_unittest.cc",
+       ]
+     }
+-    if (is_posix || is_fuchsia) {
++    if ((is_posix || is_fuchsia) && rtc_build_ssl) {
+       sources += [
+         "openssl_adapter_unittest.cc",
+         "openssl_session_cache_unittest.cc",
+diff --git a/sdk/BUILD.gn b/sdk/BUILD.gn
+index 7588baa..81f5ccf 100644
+--- a/sdk/BUILD.gn
++++ b/sdk/BUILD.gn
+@@ -23,6 +23,8 @@ group("sdk") {
+     }
+     if (is_ios) {
+       public_deps += [ ":framework_objc" ]
++    } else if (is_mac) {
++      public_deps += [ ":mac_framework_objc_static" ]
+     }
+   }
+ }
+@@ -1399,6 +1401,107 @@ if (is_ios || is_mac) {
+     }
+ 
+     if (is_mac) {
++      rtc_source_set("mac_framework_objc_static") {
++        visibility = [ "*" ]
++        allow_poison = [ "software_video_codecs", "audio_codecs", "default_task_queue" ]
++        sources = [
++          "objc/api/peerconnection/RTCAudioSource.h",
++          "objc/api/peerconnection/RTCAudioTrack.h",
++          "objc/api/peerconnection/RTCCertificate.h",
++          "objc/api/peerconnection/RTCConfiguration.h",
++          "objc/api/peerconnection/RTCCryptoOptions.h",
++          "objc/api/peerconnection/RTCDataChannel.h",
++          "objc/api/peerconnection/RTCDataChannelConfiguration.h",
++          "objc/api/peerconnection/RTCDtmfSender.h",
++          "objc/api/peerconnection/RTCFieldTrials.h",
++          "objc/api/peerconnection/RTCIceCandidate.h",
++          "objc/api/peerconnection/RTCIceServer.h",
++          "objc/api/peerconnection/RTCLegacyStatsReport.h",
++          "objc/api/peerconnection/RTCMediaConstraints.h",
++          "objc/api/peerconnection/RTCMediaSource.h",
++          "objc/api/peerconnection/RTCMediaStream.h",
++          "objc/api/peerconnection/RTCMediaStreamTrack.h",
++          "objc/api/peerconnection/RTCMetrics.h",
++          "objc/api/peerconnection/RTCMetricsSampleInfo.h",
++          "objc/api/peerconnection/RTCPeerConnection.h",
++          "objc/api/peerconnection/RTCPeerConnectionFactory.h",
++          "objc/api/peerconnection/RTCPeerConnectionFactoryOptions.h",
++          "objc/api/peerconnection/RTCRtcpParameters.h",
++          "objc/api/peerconnection/RTCRtpCodecParameters.h",
++          "objc/api/peerconnection/RTCRtpEncodingParameters.h",
++          "objc/api/peerconnection/RTCRtpHeaderExtension.h",
++          "objc/api/peerconnection/RTCRtpParameters.h",
++          "objc/api/peerconnection/RTCRtpReceiver.h",
++          "objc/api/peerconnection/RTCRtpSender.h",
++          "objc/api/peerconnection/RTCRtpTransceiver.h",
++          "objc/api/peerconnection/RTCSSLAdapter.h",
++          "objc/api/peerconnection/RTCSessionDescription.h",
++          "objc/api/peerconnection/RTCTracing.h",
++          "objc/api/peerconnection/RTCVideoSource.h",
++          "objc/api/peerconnection/RTCVideoTrack.h",
++          "objc/api/video_codec/RTCVideoDecoderVP8.h",
++          "objc/api/video_codec/RTCVideoDecoderVP9.h",
++          "objc/api/video_codec/RTCVideoEncoderVP8.h",
++          "objc/api/video_codec/RTCVideoEncoderVP9.h",
++          "objc/api/video_frame_buffer/RTCNativeI420Buffer.h",
++          "objc/api/video_frame_buffer/RTCNativeMutableI420Buffer.h",
++          "objc/base/RTCCodecSpecificInfo.h",
++          "objc/base/RTCEncodedImage.h",
++          "objc/base/RTCI420Buffer.h",
++          "objc/base/RTCLogging.h",
++          "objc/base/RTCMacros.h",
++          "objc/base/RTCMutableI420Buffer.h",
++          "objc/base/RTCMutableYUVPlanarBuffer.h",
++          "objc/base/RTCRtpFragmentationHeader.h",
++          "objc/base/RTCVideoCapturer.h",
++          "objc/base/RTCVideoCodecInfo.h",
++          "objc/base/RTCVideoDecoder.h",
++          "objc/base/RTCVideoDecoderFactory.h",
++          "objc/base/RTCVideoEncoder.h",
++          "objc/base/RTCVideoEncoderFactory.h",
++          "objc/base/RTCVideoEncoderQpThresholds.h",
++          "objc/base/RTCVideoEncoderSettings.h",
++          "objc/base/RTCVideoFrame.h",
++          "objc/base/RTCVideoFrameBuffer.h",
++          "objc/base/RTCVideoRenderer.h",
++          "objc/base/RTCYUVPlanarBuffer.h",
++          "objc/components/capturer/RTCCameraVideoCapturer.h",
++          "objc/components/capturer/RTCFileVideoCapturer.h",
++          "objc/components/renderer/metal/RTCMTLNSVideoView.h",
++          "objc/components/renderer/opengl/RTCNSGLVideoView.h",
++          "objc/components/renderer/opengl/RTCVideoViewShading.h",
++          "objc/components/video_codec/RTCCodecSpecificInfoH264.h",
++          "objc/components/video_codec/RTCDefaultVideoDecoderFactory.h",
++          "objc/components/video_codec/RTCDefaultVideoEncoderFactory.h",
++          "objc/components/video_codec/RTCH264ProfileLevelId.h",
++          "objc/components/video_codec/RTCVideoDecoderFactoryH264.h",
++          "objc/components/video_codec/RTCVideoDecoderH264.h",
++          "objc/components/video_codec/RTCVideoEncoderFactoryH264.h",
++          "objc/components/video_codec/RTCVideoEncoderH264.h",
++          "objc/components/video_frame_buffer/RTCCVPixelBuffer.h",
++          "objc/helpers/RTCDispatcher.h",
++        ]
++        if (!build_with_chromium) {
++          sources += [
++            "objc/api/logging/RTCCallbackLogger.h",
++            "objc/api/peerconnection/RTCFileLogger.h",
++          ]
++        }
++
++        deps = [
++          ":base_objc",
++          ":default_codec_factory_objc",
++          ":native_api",
++          ":native_video",
++          ":videocapture_objc",
++          ":videocodec_objc",
++          ":videotoolbox_objc",
++        ]
++
++        configs += [ "..:common_objc" ]
++
++        public_configs = [ ":common_config_objc" ]
++      }
+       mac_framework_bundle_with_umbrella_header("mac_framework_objc") {
+         info_plist = "objc/Info.plist"
+         output_name = "WebRTC"
+diff --git a/sdk/objc/components/video_codec/nalu_rewriter.cc b/sdk/objc/components/video_codec/nalu_rewriter.cc
+index ddf7346..05d15f5 100644
+--- a/sdk/objc/components/video_codec/nalu_rewriter.cc
++++ b/sdk/objc/components/video_codec/nalu_rewriter.cc
+@@ -269,8 +269,14 @@ bool H265CMSampleBufferToAnnexBBuffer(
+   // Get parameter set information.
+   int nalu_header_size = 0;
+   size_t param_set_count = 0;
+-  OSStatus status = CMVideoFormatDescriptionGetHEVCParameterSetAtIndex(
++  OSStatus status = noErr;
++  if (__builtin_available(macOS 10.13, *)) {
++    status = CMVideoFormatDescriptionGetHEVCParameterSetAtIndex(
+       description, 0, nullptr, nullptr, &param_set_count, &nalu_header_size);
++  } else {
++    RTC_LOG(LS_ERROR) << "H265 is unavailable on this system.";
++    return false;
++  }
+   if (status != noErr) {
+     RTC_LOG(LS_ERROR) << "Failed to get parameter set.";
+     return false;
+@@ -290,8 +296,13 @@ bool H265CMSampleBufferToAnnexBBuffer(
+     size_t param_set_size = 0;
+     const uint8_t* param_set = nullptr;
+     for (size_t i = 0; i < param_set_count; ++i) {
+-      status = CMVideoFormatDescriptionGetHEVCParameterSetAtIndex(
++      if (__builtin_available(macOS 10.13, *)) {
++        status = CMVideoFormatDescriptionGetHEVCParameterSetAtIndex(
+           description, i, &param_set, &param_set_size, nullptr, nullptr);
++      } else {
++        RTC_LOG(LS_ERROR) << "H265 is unavailable on this system.";
++        return false;
++      }
+       if (status != noErr) {
+         RTC_LOG(LS_ERROR) << "Failed to get parameter set.";
+         return false;
+@@ -527,9 +538,15 @@ CMVideoFormatDescriptionRef CreateH265VideoFormatDescription(
+ 
+   // Parse the SPS and PPS into a CMVideoFormatDescription.
+   CMVideoFormatDescriptionRef description = nullptr;
+-  OSStatus status = CMVideoFormatDescriptionCreateFromHEVCParameterSets(
++  OSStatus status = noErr;
++  if (__builtin_available(macOS 10.13, *)) {
++    status = CMVideoFormatDescriptionCreateFromHEVCParameterSets(
+       kCFAllocatorDefault, 3, param_set_ptrs, param_set_sizes, 4, nullptr,
+       &description);
++  } else {
++    RTC_LOG(LS_ERROR) << "H265 is unavailable on this system.";
++    return nullptr;
++  }
+   if (status != noErr) {
+     RTC_LOG(LS_ERROR) << "Failed to create video format description.";
+     return nullptr;
+diff --git a/test/BUILD.gn b/test/BUILD.gn
+index 2e22476..7d64957 100644
+--- a/test/BUILD.gn
++++ b/test/BUILD.gn
+@@ -768,7 +768,7 @@ rtc_library("encoder_settings") {
+   ]
+ }
+ 
+-rtc_library("rtc_expect_death") {
++rtc_source_set("rtc_expect_death") {
+   testonly = true
+   sources = [ "testsupport/rtc_expect_death.h" ]
+   deps = [ ":test_support" ]
+diff --git a/test/network/BUILD.gn b/test/network/BUILD.gn
+index fc56001..d3dd0e8 100644
+--- a/test/network/BUILD.gn
++++ b/test/network/BUILD.gn
+@@ -143,7 +143,7 @@ rtc_library("feedback_generator_unittest") {
+   ]
+ }
+ 
+-rtc_library("network_emulation_unittests") {
++rtc_source_set("network_emulation_unittests") {
+   testonly = true
+   deps = [
+     ":cross_traffic_unittest",
+diff --git a/test/pc/e2e/BUILD.gn b/test/pc/e2e/BUILD.gn
+index 8a5607a..8b28e64 100644
+--- a/test/pc/e2e/BUILD.gn
++++ b/test/pc/e2e/BUILD.gn
+@@ -42,7 +42,7 @@ if (rtc_include_tests) {
+   }
+ }
+ 
+-rtc_library("peer_connection_quality_test_params") {
++rtc_source_set("peer_connection_quality_test_params") {
+   visibility = [ "*" ]
+   testonly = true
+   sources = [ "peer_connection_quality_test_params.h" ]
+@@ -62,7 +62,7 @@ rtc_library("peer_connection_quality_test_params") {
+   ]
+ }
+ 
+-rtc_library("encoded_image_data_injector_api") {
++rtc_source_set("encoded_image_data_injector_api") {
+   visibility = [ "*" ]
+   testonly = true
+   sources = [ "analyzer/video/encoded_image_data_injector.h" ]
+diff --git a/test/pc/e2e/analyzer/audio/default_audio_quality_analyzer.cc b/test/pc/e2e/analyzer/audio/default_audio_quality_analyzer.cc
+index b8f1740..4de32d7 100644
+--- a/test/pc/e2e/analyzer/audio/default_audio_quality_analyzer.cc
++++ b/test/pc/e2e/analyzer/audio/default_audio_quality_analyzer.cc
+@@ -10,6 +10,8 @@
+ 
+ #include "test/pc/e2e/analyzer/audio/default_audio_quality_analyzer.h"
+ 
++#include <cstring> // fix build with -std=gnu++17
++
+ #include "api/stats_types.h"
+ #include "rtc_base/logging.h"
+ 
+diff --git a/test/pc/e2e/analyzer/video/default_encoded_image_data_injector.cc b/test/pc/e2e/analyzer/video/default_encoded_image_data_injector.cc
+index 2634e6e..11d7f4b 100644
+--- a/test/pc/e2e/analyzer/video/default_encoded_image_data_injector.cc
++++ b/test/pc/e2e/analyzer/video/default_encoded_image_data_injector.cc
+@@ -12,6 +12,7 @@
+ 
+ #include <algorithm>
+ #include <cstddef>
++#include <cstring> // fix build with -std=gnu++17
+ 
+ #include "absl/memory/memory.h"
+ #include "api/video/encoded_image.h"
+diff --git a/test/pc/e2e/analyzer/video/single_process_encoded_image_data_injector.cc b/test/pc/e2e/analyzer/video/single_process_encoded_image_data_injector.cc
+index ec0d26b..f51d57c 100644
+--- a/test/pc/e2e/analyzer/video/single_process_encoded_image_data_injector.cc
++++ b/test/pc/e2e/analyzer/video/single_process_encoded_image_data_injector.cc
+@@ -12,6 +12,7 @@
+ 
+ #include <algorithm>
+ #include <cstddef>
++#include <cstring> // fix build with -std=gnu++17
+ 
+ #include "absl/memory/memory.h"
+ #include "api/video/encoded_image.h"
+diff --git a/test/testsupport/jpeg_frame_writer.cc b/test/testsupport/jpeg_frame_writer.cc
+index 8bf1ee4..6817ee5 100644
+--- a/test/testsupport/jpeg_frame_writer.cc
++++ b/test/testsupport/jpeg_frame_writer.cc
+@@ -65,7 +65,7 @@ bool JpegFrameWriter::WriteFrame(const VideoFrame& input_frame, int quality) {
+   cinfo.image_width = input_frame.width();
+   cinfo.image_height = input_frame.height();
+   cinfo.input_components = kColorPlanes;
+-  cinfo.in_color_space = JCS_EXT_BGR;
++  cinfo.in_color_space = JCS_RGB; // JCS_EXT_BGR; <- this only in _turbo
+   jpeg_set_defaults(&cinfo);
+   jpeg_set_quality(&cinfo, quality, TRUE);
+ 
+diff --git a/video/BUILD.gn b/video/BUILD.gn
+index 14109c3..21d768b 100644
+--- a/video/BUILD.gn
++++ b/video/BUILD.gn
+@@ -242,7 +242,7 @@ rtc_library("video_stream_encoder_impl") {
+ }
+ 
+ if (rtc_include_tests) {
+-  rtc_library("video_mocks") {
++  rtc_source_set("video_mocks") {
+     testonly = true
+     sources = [ "test/mock_video_stream_encoder.h" ]
+     deps = [
+diff --git a/webrtc.gni b/webrtc.gni
+index 96b654a..636d1ce 100644
+--- a/webrtc.gni
++++ b/webrtc.gni
+@@ -12,7 +12,7 @@ import("//build/config/sanitizers/sanitizers.gni")
+ import("//build/config/sysroot.gni")
+ import("//build/config/ui.gni")
+ import("//build_overrides/build.gni")
+-import("//build_overrides/ssl/ssl.gni")
++#import("//build_overrides/ssl/ssl.gni")
+ 
+ if (!build_with_chromium && is_component_build) {
+   print("The Gn argument `is_component_build` is currently " +
+@@ -37,6 +37,25 @@ if (is_mac) {
+ }
+ 
+ declare_args() {
++  # Allow providing external ffmpeg
++  rtc_build_ffmpeg = true
++
++  # Used to specify an external ffmpeg include path when not compiling the
++  # library that comes with WebRTC (i.e. rtc_build_ffmpeg == 0).
++  rtc_ffmpeg_root = ""
++
++  # Used to specify an external ffmpeg libs.
++  rtc_ffmpeg_libs = []
++
++  # Used to specify and external opus include path when not compiling the
++  # library that comes with WebRTC (i.e. rtc_build_opus == 0).
++  rtc_opus_root = ""
++
++  # Used to specify an external opus libs.
++  rtc_opus_libs = []
++}
++
++declare_args() {
+   # Setting this to true will make RTC_EXPORT (see rtc_base/system/rtc_export.h)
+   # expand to code that will manage symbols visibility.
+   rtc_enable_symbol_export = false
+@@ -84,7 +103,10 @@ declare_args() {
+ 
+   # Used to specify an external OpenSSL include path when not compiling the
+   # library that comes with WebRTC (i.e. rtc_build_ssl == 0).
+-  rtc_ssl_root = owt_openssl_header_root
++  rtc_ssl_root = "" # owt_openssl_header_root
++
++  # Used to specify an external OpenSSL libs.
++  rtc_ssl_libs = []
+ 
+   # Selects fixed-point code where possible.
+   rtc_prefer_fixed_point = false
+@@ -151,7 +173,7 @@ declare_args() {
+   # Enabling H264 when building with MSVC is currently not supported, see
+   # bugs.webrtc.org/9213#c13 for more info.
+   rtc_use_h264 =
+-      proprietary_codecs && !is_android && !is_ios && !(is_win && !is_clang)
++      proprietary_codecs && !is_android && !is_ios && !(is_win && !is_clang && rtc_build_ffmpeg)
+ 
+   # By default, use normal platform audio support or dummy audio, but don't
+   # use file-based audio playout and record.
+@@ -213,7 +235,7 @@ declare_args() {
+   rtc_build_libvpx = !build_with_mozilla
+   rtc_libvpx_build_vp9 = !build_with_mozilla
+   rtc_build_opus = !build_with_mozilla
+-  rtc_build_ssl = !owt_use_openssl
++  rtc_build_ssl = !build_with_mozilla # owt_use_openssl
+   rtc_build_usrsctp = !build_with_mozilla
+ 
+   # Enable libevent task queues on platforms that support it.
+@@ -619,7 +641,8 @@ template("rtc_static_library") {
+ # For the same reason, testonly targets will always be expanded to
+ # source_set in order to be sure that tests are present in the test binary.
+ template("rtc_library") {
+-  if (is_component_build || (defined(invoker.testonly) && invoker.testonly)) {
++  # if (is_component_build || (defined(invoker.testonly) && invoker.testonly)) {
++  if (is_component_build) {
+     target_type = "source_set"
+   } else {
+     target_type = "static_library"
diff --git a/pkgs/development/libraries/libwebrtc/third_party.diff b/pkgs/development/libraries/libwebrtc/third_party.diff
new file mode 100644
index 000000000000..d872b4ff8ec8
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/third_party.diff
@@ -0,0 +1,75 @@
+diff --git a/BUILD.gn b/BUILD.gn
+index a62632e2c3f..ea2a9325a9c 100644
+--- a/BUILD.gn
++++ b/BUILD.gn
+@@ -11,6 +11,9 @@ assert(!is_ios, "This is not used on iOS, don't drag it in unintentionally")
+ config("system_libjpeg_config") {
+   libs = [ "jpeg" ]
+   defines = [ "USE_SYSTEM_LIBJPEG" ]
++  if (system_libjpeg_root != "") {
++    include_dirs = [ system_libjpeg_root, system_libjpeg_root + "/src" ]
++  }
+ }
+ 
+ config("libjpeg_turbo_config") {
+diff --git a/abseil-cpp/absl/meta/type_traits.h b/abseil-cpp/absl/meta/type_traits.h
+index ba87d2f0edf..b9c5340cd3c 100644
+--- a/abseil-cpp/absl/meta/type_traits.h
++++ b/abseil-cpp/absl/meta/type_traits.h
+@@ -616,8 +616,19 @@ using common_type_t = typename std::common_type<T...>::type;
+ template <typename T>
+ using underlying_type_t = typename std::underlying_type<T>::type;
+ 
++#if __cplusplus > 201703L || (defined(_MSC_VER) && _MSVC_LANG > 201703L)
++template <typename T>
++struct result_of_helper;
++template <typename F, typename ...Args>
++struct result_of_helper<F(Args...)> {
++  using type = std::invoke_result_t<F, Args...>;
++};
++template <typename T>
++using result_of_t = typename result_of_helper<T>::type;
++#else   // C++20
+ template <typename T>
+ using result_of_t = typename std::result_of<T>::type;
++#endif  // C++20
+ 
+ namespace type_traits_internal {
+ // In MSVC we can't probe std::hash or stdext::hash because it triggers a
+diff --git a/libjpeg.gni b/libjpeg.gni
+index 049348b79bd..039385c9739 100644
+--- a/libjpeg.gni
++++ b/libjpeg.gni
+@@ -6,6 +6,9 @@ declare_args() {
+   # Uses system libjpeg. If true, overrides use_libjpeg_turbo.
+   use_system_libjpeg = false
+ 
++  # Used to specify an external libjpeg root path
++  system_libjpeg_root = ""
++
+   # Uses libjpeg_turbo as the jpeg implementation. Has no effect if
+   # use_system_libjpeg is set.
+   use_libjpeg_turbo = true
+diff --git a/usrsctp/BUILD.gn b/usrsctp/BUILD.gn
+index e8a5b1f9d41..1b52f28141c 100644
+--- a/usrsctp/BUILD.gn
++++ b/usrsctp/BUILD.gn
+@@ -3,6 +3,7 @@
+ # found in the LICENSE file.
+ 
+ import("//build/toolchain/toolchain.gni")
++import("//webrtc.gni")
+ 
+ config("usrsctp_config") {
+   include_dirs = [
+@@ -145,5 +146,9 @@ static_library("usrsctp") {
+   if (is_fuchsia) {
+     defines += [ "__Userspace_os_Fuchsia" ]
+   }
+-  deps = [ "//third_party/boringssl" ]
++  if (rtc_build_ssl) {
++    deps += [ "//third_party/boringssl" ]
++  } else {
++    configs += [ "//rtc_base:external_ssl_library" ]
++  }
+ }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d9771403a6a..947f8ed0a850 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5241,6 +5241,8 @@ in
     libwebsockets_4_0;
   libwebsockets = libwebsockets_3_2;
 
+  libwebrtc = callPackage ../development/libraries/libwebrtc { };
+
   licensee = callPackage ../tools/package-management/licensee { };
 
   lidarr = callPackage ../servers/lidarr { };
