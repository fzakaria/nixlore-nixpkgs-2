From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hicolor-icon-theme: fix quoting shell variables in setup hook
Date: Mon, 21 Sep 2020 22:38:27 +0000
Message-ID: <98426.patch.fa5cb6b2a892@nixpkgs.nixlore.dev>
In-Reply-To: <98426@nixpkgs.nixlore.dev>
References: <98426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98426/commits/fa5cb6b2a8928485933dcdda4f1abedb467a0785
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/hicolor-icon-theme/setup-hook.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
index 0fd9bf85d831..df7cac08b058 100644
--- a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
+++ b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
@@ -28,17 +28,17 @@ symlinkParentIconThemes() {
             theme_name="${theme%/*}"
             theme_name="${theme_name##*/}"
             echo "  theme: $theme_name"
-            inheritance=$(sed -rne 's,^Inherits=(.*)$,\1,p' $theme)
+            inheritance=$(sed -rne 's,^Inherits=(.*)$,\1,p' "$theme")
             IFS=',' read -ra parent_themes <<< "$inheritance"
             for parent_theme in "${parent_themes[@]}"; do
                 parent_path=""
                 if [ -e "$out/share/icons/$parent_theme" ]; then
-                    parent_path="$(realpath $out/share/icons/$parent_theme)"
+                    parent_path="$(realpath "$out/share/icons/$parent_theme")"
                 else
                     IFS=':' read -ra dirs <<< $XDG_ICON_DIRS
                     for parent_dir in  "${dirs[@]}"; do
                         if [ -e "$parent_dir/icons/$parent_theme/index.theme" ]; then
-                            parent_path=$(realpath "$parent_dir/icons/$parent_theme")
+                            parent_path="$(realpath "$parent_dir/icons/$parent_theme")"
                             ln -s "$parent_path" "$out/share/icons/"
                             break
                         fi
