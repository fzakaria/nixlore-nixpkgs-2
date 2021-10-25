From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/35] qt-apps: add nullglob
Date: Mon, 25 Oct 2021 13:45:02 +0000
Message-ID: <142860.patch.8f3d5c74fb3b@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/8f3d5c74fb3b1e690fe4fa37000850e993ca86ad
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
index c085cdaca52e..3d4eb986fffd 100644
--- a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
@@ -76,6 +76,8 @@ wrapQtAppsHook() {
     [ -z "$wrapQtAppsHookHasRun" ] || return 0
     wrapQtAppsHookHasRun=1
 
+    shopt -u failglob
+    shopt -s nullglob
     local targetDirs=( "$prefix/bin" "$prefix/sbin" "$prefix/libexec" "$prefix/Applications" "$prefix/"*.app )
     echo "wrapping Qt applications in ${targetDirs[@]}"
 
@@ -100,6 +102,8 @@ wrapQtAppsHook() {
             fi
         done
     done
+    shopt -u nullglob
+    shopt -s failglob
 }
 
 fixupOutputHooks+=(wrapQtAppsHook)
