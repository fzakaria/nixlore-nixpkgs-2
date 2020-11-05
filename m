From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] wrapAppsHook: Hook that wraps executables using `appsWrapperArgs` env variable
Date: Thu, 05 Nov 2020 17:48:29 +0000
Message-ID: <102949.patch.647e8c579d7f@nixpkgs.nixlore.dev>
In-Reply-To: <102949@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949/commits/647e8c579d7fabef167c5a5b008caa46f0e9c0a7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nixpkgs we have multiple hooks that generate wrappers using
`makeWrapper`. This more than occasionally results in nested wrappers,
because multiple hooks invoked `makeWrapper`.

This commit introduces a new hook, `wrapAppsHook`, that solves the
nested wrapper issue and deduplicates some logic. This hook invokes
`makeWrapper` to build wrappers and loads its arguments from
`appsWrapperArgs`. Other hooks that create wrappers should export to
this environment variable and propagate this hook.
---
 .../wrap-apps-hook/wrap-apps-hook.sh          | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh

diff --git a/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh b/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh
new file mode 100644
index 000000000000..5a0170a24348
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh
@@ -0,0 +1,79 @@
+# shellcheck shell=bash
+appsWrapperArgs=()
+
+# Inherit arguments given in mkDerivation
+appsWrapperArgs=( ${appsWrapperArgs-} )
+
+makeAppWrapper() {
+    local original="$1"
+    local wrapper="$2"
+    shift 2
+    makeWrapper "$original" "$wrapper" "${appsWrapperArgs[@]}" "$@"
+}
+
+wrapApp() {
+    local program="$1"
+    shift 1
+    wrapProgram "$program" "${appsWrapperArgs[@]}" "$@"
+}
+
+wrapAppsHook() {
+    # skip this hook when requested
+    [ -z "${dontWrapApps-}" ] || return 0
+
+    # guard against running multiple times (e.g. due to propagation)
+    [ -z "$wrapAppsHookHasRun" ] || return 0
+    wrapAppsHookHasRun=1
+
+    local targetDirs =( "$prefix/bin" "$prefix/sbin" "$prefix/libexec"  )
+    echo "wrapping applications in ${targetDirs[@]}"
+
+    for targetDir in "${targetDirs[@]}"
+    do
+        [ -d "$targetDir" ] || continue
+
+        find "$targetDir" ! -type d -executable -print0 | while IFS= read -r -d '' file
+        do
+            # TODO: further checks
+            # Following is done e.g. for Qt
+            #
+            # patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue
+
+            # Wrap executables
+            if [ -f "$file" ]
+            then
+                echo "wrapping $file"
+                wrapApp "$file"
+            
+            # Replace symbolic links with wrapper
+            elif [ -h "$file" ]
+            then
+                target="$(readlink -e "$file")"
+                echo "wrapping $file -> $target"
+                rm "$file"
+                makeAppWrapper "$target" "$file"
+            fi
+        done
+    done
+
+    # wrap links to binaries that point outside targetDirs
+    # Note: links to binaries within targetDirs do not need
+    #       to be wrapped as the binaries have already been wrapped
+    if [[ ${#targetDirsThatExist[@]} -ne 0 ]]; then
+        find "${targetDirsThatExist[@]}" -type l -xtype f -executable -print0 |
+            while IFS= read -r -d '' linkPath; do
+                linkPathReal=$(realpath "${linkPath}")
+                for targetPath in "${targetDirsRealPath[@]}"; do
+                    if [[ "$linkPathReal" == "$targetPath"* ]]; then
+                        echo "Not wrapping link: '$linkPath' (already wrapped)"
+                        continue 2
+                    fi
+                done
+                echo "Wrapping link: '$linkPath'"
+                wrapApp "${linkPath}"
+            done
+    fi
+
+}
+
+fixupOutputHooks+=(wrapQtAppsHook)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6825cd25c2c..48d062a240e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -462,6 +462,10 @@ in
   makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = pkgs.runtimeShell; }; }
                               ../build-support/setup-hooks/make-wrapper.sh;
 
+  wrapAppsHook = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = pkgs.runtimeShell; }; }
+                              ../build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh;
+
+
   makeModulesClosure = { kernel, firmware, rootModules, allowMissing ? false }:
     callPackage ../build-support/kernel/modules-closure.nix {
       inherit kernel firmware rootModules allowMissing;
