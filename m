From: =?utf-8?q?Daniel_Rodri=CC=81guez_Troitin=CC=83o?= <danielrodriguez@fb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: Fix Darwin SDK module.
Date: Thu, 08 Apr 2021 06:40:02 +0000
Message-ID: <118781.patch.b761bb23538e@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781/commits/b761bb23538e1fd927c1dc6a8a4c6e014de01e07
X-GitHub-Login: drodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preConfigure step applies a very broad replacement of /usr and /opt
to /var/empty. However, the replacement affects also paths where /usr
and /opt appear in the middle.

One of those cases was breaking the Darwin SDK CMake module. In that
module many of the paths are relative to the SDK root (which is hold in
CMake variables like `_CMAKE_OSX_SYSROOT_PATH`), which actually include
an /usr path, with headers and libraries inside. The replacement was
breaking those paths, and making very difficult to use CMake to target
macOS, or other Darwin platforms.

The changes modify the replacement to skip lines where the replacement
is preceeded by the variables used in the CMake files.
---
 pkgs/development/tools/build-managers/cmake/setup-hook.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index 89e8e0e197a0..7ed05ba13d94 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -4,10 +4,14 @@ addCMakeParams() {
 
 fixCmakeFiles() {
     # Replace occurences of /usr and /opt by /var/empty.
+    # However, avoid replacing when /usr appears in the middle of a path with
+    # _CMAKE_OSX_SYSROOT_PATH or sdk_path variables preceding it. Those cases
+    # happen in the files related to the Darwin platform, and they relate to
+    # the Xcode SDK. Replacing by /var/empty in those cases would be incorrect.
     echo "fixing cmake files..."
     find "$1" \( -type f -name "*.cmake" -o -name "*.cmake.in" -o -name CMakeLists.txt \) -print |
         while read fn; do
-            sed -e 's^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"
+            sed -e '/\${\(_CMAKE_OSX_SYSROOT_PATH\|sdk_path\)}\/usr/! s^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"
             mv "$fn.tmp" "$fn"
         done
 }
