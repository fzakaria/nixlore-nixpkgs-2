From: "Joscha Feth" <joscha@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeWrapper: add --add-post-flags arg
Date: Fri, 23 Jul 2021 04:47:40 +0000
Message-ID: <131170.patch.8b03b3d652e2@nixpkgs.nixlore.dev>
In-Reply-To: <131170@nixpkgs.nixlore.dev>
References: <131170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131170/commits/8b03b3d652e233680fb54a2a9d91e78941d8cf8f
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/make-wrapper.sh | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 8b7012677cd5..2a59cbc9ebd4 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -11,15 +11,16 @@ assertExecutable() {
 # makeWrapper EXECUTABLE OUT_PATH ARGS
 
 # ARGS:
-# --argv0       NAME    : set name of executed process to NAME
-#                         (otherwise it’s called …-wrapped)
-# --set         VAR VAL : add VAR with value VAL to the executable’s
-#                         environment
-# --set-default VAR VAL : like --set, but only adds VAR if not already set in
-#                         the environment
-# --unset       VAR     : remove VAR from the environment
-# --run         COMMAND : run command before the executable
-# --add-flags   FLAGS   : add FLAGS to invocation of executable
+# --argv0           NAME    : set name of executed process to NAME
+#                             (otherwise it’s called …-wrapped)
+# --set             VAR VAL : add VAR with value VAL to the executable’s
+#                             environment
+# --set-default     VAR VAL : like --set, but only adds VAR if not already set in
+#                             the environment
+# --unset           VAR     : remove VAR from the environment
+# --run             COMMAND : run command before the executable
+# --add-flags       FLAGS   : add FLAGS to invocation of executable before the executable; e.g. `FLAGS $@`
+# --add-post-flags  FLAGS   : add FLAGS behind the argument array passed to the executable; e.g. `$@ FLAGS`
 
 # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
 # --suffix
@@ -31,7 +32,7 @@ makeWrapper() {
     local original="$1"
     local wrapper="$2"
     local params varName value command separator n fileNames
-    local argv0 flagsBefore flags
+    local argv0 flagsBefore flagsAfter flags
 
     assertExecutable "$original"
 
@@ -98,6 +99,10 @@ makeWrapper() {
             flags="${params[$((n + 1))]}"
             n=$((n + 1))
             flagsBefore="$flagsBefore $flags"
+        elif [[ "$p" == "--add-post-flags" ]]; then
+            flags="${params[$((n + 1))]}"
+            n=$((n + 1))
+            flagsAfter="$flagsAfter $flags"
         elif [[ "$p" == "--argv0" ]]; then
             argv0="${params[$((n + 1))]}"
             n=$((n + 1))
@@ -107,7 +112,7 @@ makeWrapper() {
     done
 
     echo exec ${argv0:+-a \"$argv0\"} \""$original"\" \
-         "$flagsBefore" '"$@"' >> "$wrapper"
+         "$flagsBefore" '"$@"' "$flagsAfter" >> "$wrapper"
 
     chmod +x "$wrapper"
 }
