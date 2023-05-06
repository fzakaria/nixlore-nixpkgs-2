From: "Kalle Lindqvist" <kalle.lindqvist@yutani.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: fix cp error in gtk-icon-cache trigger
Date: Sat, 06 May 2023 22:18:55 +0000
Message-ID: <230410.patch.613e71f7a2d1@nixpkgs.nixlore.dev>
In-Reply-To: <230410@nixpkgs.nixlore.dev>
References: <230410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230410/commits/613e71f7a2d1455d1b39a344d3ca96744584a69d
X-GitHub-Login: ellakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file gets read only permissions which means that the trigger will
fail on all subsequent runs after the first since its write protected.
With -f we ignore the write protection of the file.
---
 pkgs/development/libraries/flatpak/fix-test-paths.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/flatpak/fix-test-paths.patch b/pkgs/development/libraries/flatpak/fix-test-paths.patch
index 683cdbcaf18c..8aea82cf73a9 100644
--- a/pkgs/development/libraries/flatpak/fix-test-paths.patch
+++ b/pkgs/development/libraries/flatpak/fix-test-paths.patch
@@ -182,7 +182,7 @@ index d9fc8251..d8ddb96e 100755
  
  if command -v gtk-update-icon-cache >/dev/null && test -d "$1/exports/share/icons/hicolor"; then
 -    cp /usr/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"
-+    cp @hicolorIconTheme@/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"
++    cp -f @hicolorIconTheme@/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"
      for dir in "$1"/exports/share/icons/*; do
          if test -f "$dir/index.theme"; then
 -            if ! gtk-update-icon-cache --quiet "$dir"; then
