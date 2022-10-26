From: "Anthony Carrico" <acarrico@memebeam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Adds mythtv fix-qmake-var-syntax patch
Date: Wed, 26 Oct 2022 15:49:14 +0000
Message-ID: <197930.patch.79cbb2d58b6a@nixpkgs.nixlore.dev>
In-Reply-To: <197930@nixpkgs.nixlore.dev>
References: <197930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197930/commits/79cbb2d58b6acce4438e595420e98516bb7fd23c
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mythtv/fix-qmake-var-syntax.patch          | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 pkgs/applications/video/mythtv/fix-qmake-var-syntax.patch

diff --git a/pkgs/applications/video/mythtv/fix-qmake-var-syntax.patch b/pkgs/applications/video/mythtv/fix-qmake-var-syntax.patch
new file mode 100644
index 000000000000..8213429c8956
--- /dev/null
+++ b/pkgs/applications/video/mythtv/fix-qmake-var-syntax.patch
@@ -0,0 +1,12 @@
+diff -Naur b/configure c/configure
+--- b/configure	2022-04-22 14:39:29.998895626 -0400
++++ c/configure	2022-04-22 14:38:36.688266601 -0400
+@@ -6296,7 +6296,7 @@
+ 
+ # add some linker flags
+ check_ldflags -Wl,--warn-common
+-check_ldflags '-Wl,-rpath-link,\${SRC_PATH_BARE}/external/FFmpeg/libpostproc:\${SRC_PATH_BARE}/external/FFmpeg/libswresample:\${SRC_PATH_BARE}/external/FFmpeg/libswscale:\${SRC_PATH_BARE}/external/FFmpeg/libavfilter:\${SRC_PATH_BARE}/external/FFmpeg/libavdevice:\${SRC_PATH_BARE}/external/FFmpeg/libavformat:\${SRC_PATH_BARE}/external/FFmpeg/libavcodec:\${SRC_PATH_BARE}/external/FFmpeg/libavutil:\${SRC_PATH_BARE}/external/FFmpeg/libavresample'
++check_ldflags '-Wl,-rpath-link,\$\${SRC_PATH_BARE}/external/FFmpeg/libpostproc:\$\${SRC_PATH_BARE}/external/FFmpeg/libswresample:\$\${SRC_PATH_BARE}/external/FFmpeg/libswscale:\$\${SRC_PATH_BARE}/external/FFmpeg/libavfilter:\$\${SRC_PATH_BARE}/external/FFmpeg/libavdevice:\$\${SRC_PATH_BARE}/external/FFmpeg/libavformat:\$\${SRC_PATH_BARE}/external/FFmpeg/libavcodec:\$\${SRC_PATH_BARE}/external/FFmpeg/libavutil:\$\${SRC_PATH_BARE}/external/FFmpeg/libavresample'
+ enabled rpath && add_ldexeflags -Wl,-rpath,$libdir
+ enabled rpath && add_ldlibflags -Wl,-rpath,$libdir
+ test_ldflags -Wl,-Bsymbolic && append SHFLAGS -Wl,-Bsymbolic
