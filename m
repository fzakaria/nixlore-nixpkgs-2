From: "Boey Maun Suang" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fixGPRBuildDarwinDylibNames: init setup hook
Date: Thu, 19 Jan 2023 05:29:45 +0000
Message-ID: <211526.patch.421c84a73218@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526/commits/421c84a732184287d80ed7708b595aa70251f62f
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The differences between this hook and the existing fixDarwinDylibNames
are:
- it rewrites dylib dependencies of the form `@rpath/libfoo.dylib`
  instead of `libfoo.dylib`, as the former is what results in projects
  built with GPRBuild on Darwin;
- it does so in Mach-O executables as well as dylibs; and
- it tries to be a bit faster and safer regarding bash pitfalls.

Writing a separate hook allows us to avoid an immediate mass rebuild of
Darwin packages, and initially use the hook only on GPRBuild packages
where the existing fixDarwinDylibNames hook does not work.  Ideally,
this hook would be incorporated into fixDarwinDylibNames in future, and
cease to exist separately.
---
 .../fix-gprbuild-darwin-dylib-names.sh        | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/fix-gprbuild-darwin-dylib-names.sh

diff --git a/pkgs/build-support/setup-hooks/fix-gprbuild-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-gprbuild-darwin-dylib-names.sh
new file mode 100644
index 000000000000..d12d548e8d04
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/fix-gprbuild-darwin-dylib-names.sh
@@ -0,0 +1,94 @@
+#shellcheck shell=bash
+
+# On macOS, binaries refer to dynamic library dependencies using
+# either:
+# - paths relative to those in specific environment variables (e.g.
+#   "libicudata.dylib", searched relative to $DYLD_LIBRARY_PATH and
+#   $DYLD_FALLBACK_LIBRARY_PATH);
+# - paths relative to dynamic locations that are denoted by special tokens
+#   (e.g. "@rpath/libicudata.dylib"); or
+# - absolute paths (e.g. "/nix/store/.../lib/libicudata.dylib").
+# (See the dyld(1) man page for an overview.)
+#
+# In Nix, the latter is preferred since it allows programs to just work.  When
+# linking against a library (e.g. "-licudata"), the linker uses the install name
+# embedded in the dylib (which can be shown using "otool -D").  Most packages
+# create dylibs with absolute install names, but some do not.  This setup hook
+# fixes dylibs by setting their install names to their absolute path (using
+# "install_name_tool -id").  It also rewrites references in other dylibs to
+# absolute paths.
+
+#shellcheck disable=SC2016
+fixupOutputHooks+=('fixGPRBuildDarwinDylibNamesIn $prefix')
+
+fixGPRBuildDarwinDylibNamesIn() {
+    if (( $# == 0 )); then
+        echo "Error: no directory specified" >&2
+        exit 1
+    fi
+
+    local dir="$1"
+
+    # The `mapfile -t -d '' array_name < {file_with_NUL_delimiters}` pattern
+    # avoids pitfalls with unsafe characters in file names, and works for bash
+    # 4.4+; see e.g. https://mywiki.wooledge.org/BashProgramming/03 (Working
+    # with files)
+    #
+    # While we only want to change Mach-O executables and dylibs, the dylib
+    # dependencies in them may be to symlinks to the target dylib, so we must
+    # catch those too.
+    mapfile -t -d '' candidates < <( \
+        find -P "$dir" \( \
+                -executable -type f \
+                -o \
+                -name "*.dylib" \
+            \) -print0
+    )
+
+    local -a executables dylibRefs dylibs
+    for c in "${candidates[@]}"; do
+        if [[ "$c" =~ .dylib$ ]]; then
+            dylibRefs+=("$c")
+        fi
+
+        res="$(file --no-dereference "$c")"
+        if [[ "$res" =~ Mach-O.*executable ]]; then
+            executables+=("$c")
+        # There may be Mach-O shared library stubs or fixed virtual memory
+        # shared libraries; we can't change those
+        elif [[ "$res" =~ Mach-O.*linked\ shared\ library &&
+                ! "$res" =~ stub ]]; then
+            dylibs+=("$c")
+        fi
+    done
+
+    local flags=()
+    for dylibRef in "${dylibRefs[@]}"; do
+        flags+=(-change "@rpath/${dylibRef##*/}" "$dylibRef")
+    done
+
+    for exe in "${executables[@]}"; do
+        echo "$exe: fixing executable"
+        fixGPRBuildDarwinDylibNames "$exe" "${flags[@]}"
+    done
+
+    for dylib in "${dylibs[@]}"; do
+        echo "$dylib: fixing dylib"
+        fixGPRBuildDarwinDylibNames "$dylib" "${flags[@]}"
+    done
+}
+
+# First positional parameter is the file to change; remaining positional
+# parameters are the dylib dependencies to rewrite
+fixGPRBuildDarwinDylibNames() {
+    f="$1"
+    shift
+    int_out=$(@targetPrefix@install_name_tool -id "$f" "$@" "$f" 2>&1)
+    result=$?
+    if (( "$result" != 0 )); then
+        echo "$int_out" >&2
+        exit "$result"
+    fi
+}
+
+fixGPRBuildDarwinDylibNamesIn "$@"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d3fb3c56467..86ab1e30a250 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1115,6 +1115,12 @@ with pkgs;
     meta.platforms = lib.platforms.darwin;
   } ../build-support/setup-hooks/fix-darwin-dylib-names.sh;
 
+  fixGPRBuildDarwinDylibNames = makeSetupHook {
+    name = "fix-gprbuild-darwin-dylib-names-hook";
+    substitutions = { inherit (binutils) targetPrefix; };
+    meta.platforms = lib.platforms.darwin;
+  } ../build-support/setup-hooks/fix-gprbuild-darwin-dylib-names.sh;
+
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
   desktopToDarwinBundle = makeSetupHook {
