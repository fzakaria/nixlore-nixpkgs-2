From: "Bart Bakker" <bart@thesoftwarecraft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-wrapper: prevent duplicate path entries
Date: Mon, 23 Nov 2020 12:44:10 +0000
Message-ID: <104665.patch.41f320e4d931@nixpkgs.nixlore.dev>
In-Reply-To: <104665@nixpkgs.nixlore.dev>
References: <104665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104665/commits/41f320e4d931ce29f056af2e67f5fce37b237633
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies such as GTK are widely used and set by both WMs and X
applications. Due to cascading effects, these paths can get quite long with many
duplicates, and exceed `PATH_MAX`. This is turn causes some applications to
break (e.g. `firejail` with recent security patches).

This patch makes the wrapper script test whether the entry is already in the
path, and extends the path only for new entries.
---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 8b7012677cd5..312e8f48995d 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -67,11 +67,16 @@ makeWrapper() {
             value="${params[$((n + 3))]}"
             n=$((n + 3))
             if test -n "$value"; then
-                if test "$p" = "--suffix"; then
-                    echo "export $varName=\$$varName\${$varName:+${separator@Q}}${value@Q}" >> "$wrapper"
-                else
-                    echo "export $varName=${value@Q}\${$varName:+${separator@Q}}\$$varName" >> "$wrapper"
-                fi
+                IFS="${separator}" read -r -a values <<< "${value}"
+                for x in "${values[@]}"; do
+                    echo "if [[ \"${separator}\$${varName}${separator}\" != *'${separator}${x}${separator}'* ]]; then"
+                    if test "$p" = "--suffix"; then
+                        echo "export $varName=\$$varName\${$varName:+${separator@Q}}${x@Q}"
+                    else
+                        echo "export $varName=${x@Q}\${$varName:+${separator@Q}}\$$varName"
+                    fi
+                    echo "fi"
+                done >> "$wrapper"
             fi
         elif [[ "$p" == "--suffix-each" ]]; then
             varName="${params[$((n + 1))]}"
