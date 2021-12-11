From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: separate export and dynamic variable assignment
Date: Sat, 11 Dec 2021 16:42:30 +0000
Message-ID: <150272.patch.53a12f878e51@nixpkgs.nixlore.dev>
In-Reply-To: <150272@nixpkgs.nixlore.dev>
References: <150272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150272/commits/53a12f878e51cc00c311c62bbf4156553fea2460
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/setup-hook.sh      |  4 ++--
 pkgs/build-support/cc-wrapper/setup-hook.sh            |  4 ++--
 .../libraries/gettext/gettext-setup-hook.sh            |  2 +-
 pkgs/stdenv/generic/setup.sh                           | 10 ++++++++++
 4 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 7e9547b96c25..bde11fda3b14 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -14,7 +14,7 @@ bintoolsWrapper_addLDVars () {
     getHostRoleEnvHook
 
     if [[ -d "$1/lib64" && ! -L "$1/lib64" ]]; then
-        export NIX_LDFLAGS${role_post}+=" -L$1/lib64"
+        exportAppend "NIX_LDFLAGS$role_post" "-L$1/lib64"
     fi
 
     if [[ -d "$1/lib" ]]; then
@@ -24,7 +24,7 @@ bintoolsWrapper_addLDVars () {
         # directories and bloats the size of the environment variable space.
         local -a glob=( $1/lib/lib* )
         if [ "${#glob[*]}" -gt 0 ]; then
-            export NIX_LDFLAGS${role_post}+=" -L$1/lib"
+            exportAppend "NIX_LDFLAGS$role_post" " -L$1/lib"
         fi
     fi
 }
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 6a913cc4eac7..1935e0b25bb8 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -69,11 +69,11 @@ ccWrapper_addCVars () {
     getHostRoleEnvHook
 
     if [ -d "$1/include" ]; then
-        export NIX_CFLAGS_COMPILE${role_post}+=" -isystem $1/include"
+        exportAppend "NIX_CFLAGS_COMPILE$role_post" " -isystem $1/include"
     fi
 
     if [ -d "$1/Library/Frameworks" ]; then
-        export NIX_CFLAGS_COMPILE${role_post}+=" -iframework $1/Library/Frameworks"
+        exportAppend "NIX_CFLAGS_COMPILE$role_post" " -iframework $1/Library/Frameworks"
     fi
 }
 
diff --git a/pkgs/development/libraries/gettext/gettext-setup-hook.sh b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
index 5cc9655a89bc..c12c092352fa 100644
--- a/pkgs/development/libraries/gettext/gettext-setup-hook.sh
+++ b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
@@ -13,5 +13,5 @@ addEnvHooks "$hostOffset" gettextDataDirsHook
 if [ -n "@gettextNeedsLdflags@" -a -z "${dontAddExtraLibs-}" ]; then
     # See pkgs/build-support/setup-hooks/role.bash
     getHostRole
-    export NIX_LDFLAGS${role_post}+=" -lintl"
+    exportAppend "NIX_LDFLAGS$role_post" " -lintl"
 fi
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 2951813c0f71..c45d8e70672e 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -249,6 +249,16 @@ printWords() {
     printf '%s ' "$@"
 }
 
+# This function was created to separate the assign and the export step of a dynamic variable
+# abstracted in a function since used in several places
+# Note: $append can't contain " (double quotes)
+exportAppend() {
+    local ref="$1"
+    local append="$2"
+    eval "$ref=\"${!ref:-}$append\""
+    export "$ref"
+}
+
 ######################################################################
 # Initialisation.
 
