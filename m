From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt6.qtbase: fix resolving install paths of qt tools
Date: Mon, 06 Feb 2023 14:00:53 +0000
Message-ID: <214943.patch.fed8b1b6ae54@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943/commits/fed8b1b6ae5457816daf2ee93961186028ad1941
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix   |  7 ++
 ...base-qmake-qt-prepare-tool-find-qt-tool.sh | 81 +++++++++++++++++++
 .../patches/qtbase-qmake-qt-prepare-tool.diff | 41 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 130 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh
 create mode 100644 pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool.diff

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 9664f005d7ee..a5bd65ad43bb 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -15,6 +15,8 @@
 , cmake
 , ninja
 , writeText
+, writeShellScript
+, substituteAll
 , gstreamer
 , gst-plugins-base
 , gst-plugins-good
@@ -65,6 +67,11 @@ let
             url = "https://github.com/Homebrew/formula-patches/raw/c363f0edf9e90598d54bc3f4f1bacf95abbda282/qt/qt_internal_check_if_path_has_symlinks.patch";
             sha256 = "sha256-Gv2L8ymZSbJxcmUijKlT2NnkIB3bVH9D7YSsDX2noTU=";
           })
+          (substituteAll {
+            src = ./patches/qtbase-qmake-qt-prepare-tool.diff;
+            findQtTool = writeShellScript "find-qt-tool.sh" (
+              builtins.readFile ./patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh);
+          })
         ];
       };
       env = callPackage ./qt-env.nix {};
diff --git a/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh b/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh
new file mode 100644
index 000000000000..11576630a3f8
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh
@@ -0,0 +1,81 @@
+# find absolute path of a qt tool
+
+# this script is called from qtbase-dev/mkspecs/features/qt_functions.prf
+
+# resolution order:
+# 1. try $QMAKE_<TOOL_NAME> - example: tool_name=lrelease -> $QMAKE_LRELEASE
+# 2. search in $instloc passed by qt_functions.prf
+# 3. search in all prefixes in $QMAKEPATH
+# 4. search in $PATH
+
+# limitations:
+# tool_name and instloc_dir must be a basename, cannot be a path.
+
+if [ $# == 0 ] || (( $# > 2 )) || [ -z "$1" ]; then
+    echo 'usage: find-qt-tool.sh tool_name [instloc]' >&2
+    exit 1
+fi
+
+# example: lrelease
+tool_name="$1"
+
+# absolute path to bin/ or libexec/.
+# can also be just bin or libexec, or empty.
+instloc="${2:-bin}"
+
+if (( "${NIX_DEBUG:-0}" >= 1 )); then
+  log() {
+    echo "find-qt-tool.sh $tool_name: $*" >&2
+  }
+else
+  log() { :; }
+fi
+
+# test: tool was not found
+#log "not found"; exit
+
+# example: some-tool.pl -> QMAKE_SOME_TOOL_PL
+tool_cmd_env=QMAKE_$(echo "$tool_name" | tr '[:lower:][:punct:]' '[:upper:]_')
+tool_cmd="${!tool_cmd_env}"
+if [ -n "$tool_cmd" ]; then
+  log "using env $tool_cmd_env: $tool_cmd"
+  echo "$tool_cmd"
+  exit
+fi
+
+instloc_prefix=${instloc%/*} # usually ${qtbase.dev}
+instloc_dir=${instloc##*/} # bin or libexec
+
+if [ "${instloc_prefix:0:1}" != '/' ]; then
+    log "ignoring non-absolute instloc_prefix: $instloc_prefix"
+    instloc_prefix=
+fi
+
+if [ -z "$instloc_dir" ]; then
+    log 'instloc_dir is empty, using instloc_dir=bin'
+    instloc_dir=bin
+fi
+
+tool_relpath="$instloc_dir/$tool_name"
+while read -d: prefix; do
+  if ! [ -e "$prefix" ]; then continue; fi
+  tool_cmd="$prefix/$tool_relpath"
+  if ! [ -e "$tool_cmd" ]; then
+    #log "missing in QMAKEPATH: tool_cmd=$tool_cmd"
+    continue
+  fi
+  log "found in QMAKEPATH: $tool_cmd"
+  echo "$tool_cmd"
+  exit
+done <<< "$instloc_prefix:$QMAKEPATH:" # append : to path to also read last item
+log "not found ${tool_relpath@Q} in instloc_prefix=$instloc_prefix or QMAKEPATH=$QMAKEPATH"
+
+#log "trying PATH ..."
+if tool_cmd=$(command -v "$tool_name"); then
+  log "found in PATH: $tool_cmd"
+    echo "$tool_cmd"
+    exit
+fi
+log "not found ${tool_name@Q} in PATH=${PATH@Q}"
+
+log "not found, giving up. hint: set env: $tool_cmd_env=/absolute/path/to/$tool_name"
diff --git a/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool.diff b/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool.diff
new file mode 100644
index 000000000000..98e5ea35d7aa
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool.diff
@@ -0,0 +1,41 @@
+--- a/mkspecs/features/qt_functions.prf
++++ b/mkspecs/features/qt_functions.prf
+@@ -95,20 +95,28 @@
+         } else {
+             instloc = $$5
+         }
+-        cmd = $$instloc/$$2
+-        exists($${cmd}.pl) {
+-            $${1}_EXE = $${cmd}.pl
+-            cmd = perl -w $$system_path($${cmd}.pl)
++        # ${qtbase.dev}/mkspecs/features/find-qt-tool.sh
++        find_qt_tool = @findQtTool@
++        # extensions: pl, exe, app
++        cmd = $$system("$${find_qt_tool} $${2}.pl $${instloc}")
++        !isEmpty(cmd) {
++            # pl
++            $${1}_EXE = $${cmd}
++            cmd = perl -w $$system_path($${cmd})
+         } else: contains(QMAKE_HOST.os, Windows) {
+-            $${1}_EXE = $${cmd}.exe
+-            cmd = $$system_path($${cmd}.exe)
++            # exe
++            cmd = $$system("$${find_qt_tool} $${2}.exe $${instloc}")
++            $${1}_EXE = $${cmd}
+         } else:contains(QMAKE_HOST.os, Darwin) {
+-            BUNDLENAME = $${cmd}.app/Contents/MacOS/$$2
+-            exists($$BUNDLENAME) {
+-                cmd = $$BUNDLENAME
++            # app
++            cmd = $$system("$${find_qt_tool} $${2}.app $${instloc}")
++            !isEmpty(cmd) {
++                cmd = $${cmd}/Contents/MacOS/$${2}
++                $${1}_EXE = $$cmd
+             }
+-            $${1}_EXE = $$cmd
+         } else {
++            # no extension
++            cmd = $$system("$${find_qt_tool} $${2} $${instloc}")
+             $${1}_EXE = $$cmd
+         }
+     } else {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cadabf0abe63..8349b0ae78bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22733,7 +22733,7 @@ with pkgs;
   qt6 = recurseIntoAttrs (makeOverridable
     (import ../development/libraries/qt-6) {
       inherit newScope;
-      inherit lib fetchurl fetchpatch fetchgit fetchFromGitHub makeSetupHook makeWrapper writeText;
+      inherit lib fetchurl fetchpatch fetchgit fetchFromGitHub makeSetupHook makeWrapper writeText writeShellScript substituteAll;
       inherit bison cups dconf harfbuzz libGL perl gtk3 ninja;
       inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi;
       inherit darwin buildPackages libglvnd;
