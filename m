From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapQtAppsHook: wrap binaries in all outputs
Date: Wed, 08 Jul 2020 12:01:00 +0000
Message-ID: <92710.patch.2d3d59613913@nixpkgs.nixlore.dev>
In-Reply-To: <92710@nixpkgs.nixlore.dev>
References: <92710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92710/commits/2d3d596139131e7d0e32dcf599740dbcec2bba34
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/hooks/wrap-qt-apps-hook.sh  | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
index 7356c8ee3560..22b06934021b 100644
--- a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
@@ -16,6 +16,21 @@ qtUnseenHostPath() {
     return 0
 }
 
+qtFixupPrefixSeen=()
+
+qtUnseenFixupPrefix() {
+    for prefix in "${qtFixupPrefixSeen[@]}"
+    do
+        if [ "${prefix:?}" == "$1" ]
+        then
+            return 1
+        fi
+    done
+
+    qtFixupPrefixSeen+=("$1")
+    return 0
+}
+
 qtHostPathHook() {
     qtUnseenHostPath "$1" || return 0
 
@@ -70,8 +85,7 @@ wrapQtAppsHook() {
     [ -z "${dontWrapQtApps-}" ] || return 0
 
     # guard against running multiple times (e.g. due to propagation)
-    [ -z "$wrapQtAppsHookHasRun" ] || return 0
-    wrapQtAppsHookHasRun=1
+    qtUnseenFixupPrefix "$prefix" || return 0
 
     local targetDirs=( "$prefix/bin" "$prefix/sbin" "$prefix/libexec"  )
     echo "wrapping Qt applications in ${targetDirs[@]}"
