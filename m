From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/47] deepin.setupHook: search hard coded paths in a single pass
Date: Tue, 07 Jul 2020 19:36:02 +0000
Message-ID: <92625.patch.e35d0d44df8c@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/e35d0d44df8c1c956b2d2ae4b2f5e8d992989280
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/setup-hook.sh | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/deepin/setup-hook.sh b/pkgs/desktops/deepin/setup-hook.sh
index ce1d7330a222..6900e2561d90 100755
--- a/pkgs/desktops/deepin/setup-hook.sh
+++ b/pkgs/desktops/deepin/setup-hook.sh
@@ -18,13 +18,23 @@ searchHardCodedPaths() {
 
     local path=$1
 
-    echo ----------- looking for command invocations in $path
-    grep --color=always -r -E '\<(ExecStart|Exec|startDetached|execute|exec\.(Command|LookPath))\>' $path || true
+    local display_path=$path
+    if [ -z "$display_path" ]; then
+        display_path=$(pwd)
+    fi
+
+    echo ---------- looking for hard coded paths and command invocations in $display_path
 
-    echo ----------- looking for hard coded paths in $path
-    grep --color=always $binary -r -E '/(usr|bin|sbin|etc|var|opt)\>' $path || true
+    grep \
+        --color=always \
+        $binary \
+        -r \
+        -E '(/usr|/bin|/sbin|/etc|/var|/opt|(\<(ExecStart|Exec|startDetached|execute|exec\.(Command|LookPath))))\>' \
+        $path \
+     | sort \
+     || true
 
-    echo ----------- done
+    echo ---------- done
 }
 
 fixPath() {
