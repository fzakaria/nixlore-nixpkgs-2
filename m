From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] hicolor-icon-theme: add nullglob
Date: Mon, 25 Oct 2021 13:45:08 +0000
Message-ID: <142860.patch.a00e89694b35@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/a00e89694b350a2a29f5910cb38d8da324c229de
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/hicolor-icon-theme/setup-hook.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
index df7cac08b058..dd80049b09ea 100644
--- a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
+++ b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
@@ -30,6 +30,8 @@ symlinkParentIconThemes() {
             echo "  theme: $theme_name"
             inheritance=$(sed -rne 's,^Inherits=(.*)$,\1,p' "$theme")
             IFS=',' read -ra parent_themes <<< "$inheritance"
+            shopt -u failglob
+            shopt -s nullglob
             for parent_theme in "${parent_themes[@]}"; do
                 parent_path=""
                 if [ -e "$out/share/icons/$parent_theme" ]; then
@@ -46,6 +48,8 @@ symlinkParentIconThemes() {
                 fi
                 echo "    parent: $parent_theme	-> $parent_path"
             done
+            shopt -u nullglob
+            shopt -s failglob
         done
     fi
 }
