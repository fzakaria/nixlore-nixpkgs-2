From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] wrapGAppsHook: migrate to wrapAppsHook
Date: Thu, 05 Nov 2020 17:48:30 +0000
Message-ID: <102949.patch.e3d42d5ad043@nixpkgs.nixlore.dev>
In-Reply-To: <102949@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949/commits/e3d42d5ad0436c5b75018da7d6880a5dfd35d77a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/wrap-gapps-hook/default.nix   |  4 +-
 .../wrap-gapps-hook/wrap-gapps-hook.sh        | 59 +++----------------
 2 files changed, 9 insertions(+), 54 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
index 5a87893d9726..3a6cfd830492 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , makeSetupHook
-, makeWrapper
+, wrapAppsHook
 , gobject-introspection
 , gtk3
 , librsvg
@@ -32,7 +32,7 @@ makeSetupHook {
     librsvg
 
     # We use the wrapProgram function.
-    makeWrapper
+    wrapAppsHook
   ];
   substitutions = {
     passthru.tests = let
diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
index 1a46e075dbe7..6cfb4e6a5f27 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
@@ -1,6 +1,10 @@
 # shellcheck shell=bash
+appsWrapperArgs=()
 gappsWrapperArgs=()
 
+# Inherit arguments given in mkDerivation
+gappsWrapperArgs=( ${gappsWrapperArgs-} )
+
 find_gio_modules() {
     if [ -d "$1/lib/gio/modules" ] && [ -n "$(ls -A "$1/lib/gio/modules")" ] ; then
         gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$1/lib/gio/modules")
@@ -36,58 +40,9 @@ gappsWrapperArgsHook() {
             gappsWrapperArgs+=(--prefix "$v" : "${!v}")
         fi
     done
-}
-
-preFixupPhases+=" gappsWrapperArgsHook"
-
-wrapGApp() {
-    local program="$1"
-    shift 1
-    wrapProgram "$program" "${gappsWrapperArgs[@]}" "$@"
-}
 
-# Note: $gappsWrapperArgs still gets defined even if ${dontWrapGApps-} is set.
-wrapGAppsHook() {
-    # guard against running multiple times (e.g. due to propagation)
-    [ -z "$wrapGAppsHookHasRun" ] || return 0
-    wrapGAppsHookHasRun=1
-
-    if [[ -z "${dontWrapGApps:-}" ]]; then
-        targetDirsThatExist=()
-        targetDirsRealPath=()
-
-        # wrap binaries
-        targetDirs=("${prefix}/bin" "${prefix}/libexec")
-        for targetDir in "${targetDirs[@]}"; do
-            if [[ -d "${targetDir}" ]]; then
-                targetDirsThatExist+=("${targetDir}")
-                targetDirsRealPath+=("$(realpath "${targetDir}")/")
-                find "${targetDir}" -type f -executable -print0 |
-                    while IFS= read -r -d '' file; do
-                        echo "Wrapping program '${file}'"
-                        wrapGApp "${file}"
-                    done
-            fi
-        done
-
-        # wrap links to binaries that point outside targetDirs
-        # Note: links to binaries within targetDirs do not need
-        #       to be wrapped as the binaries have already been wrapped
-        if [[ ${#targetDirsThatExist[@]} -ne 0 ]]; then
-            find "${targetDirsThatExist[@]}" -type l -xtype f -executable -print0 |
-                while IFS= read -r -d '' linkPath; do
-                    linkPathReal=$(realpath "${linkPath}")
-                    for targetPath in "${targetDirsRealPath[@]}"; do
-                        if [[ "$linkPathReal" == "$targetPath"* ]]; then
-                            echo "Not wrapping link: '$linkPath' (already wrapped)"
-                            continue 2
-                        fi
-                    done
-                    echo "Wrapping link: '$linkPath'"
-                    wrapGApp "${linkPath}"
-                done
-        fi
-    fi
+    # Extend the appsWrapperArgs for wrapAppsHook
+    appsWrapperArgs+=gappsWrapperArgs
 }
 
-fixupOutputHooks+=(wrapGAppsHook)
+preFixupPhases+=" gappsWrapperArgsHook"
