From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] fixup line wrapping
Date: Wed, 08 Dec 2021 22:09:36 +0000
Message-ID: <149731.patch.2335297d25d7@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/2335297d25d7fe95786787dd4b8af5030ee51a62
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/auto-patchelf-py.sh           |  9 +-------
 .../setup-hooks/auto-patchelf.py              | 23 +++++++++----------
 pkgs/top-level/all-packages.nix               |  8 +++----
 3 files changed, 16 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
index 8911f92a5de5..59bb540891f4 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
@@ -71,14 +71,7 @@ autoPatchelf() {
 # So what we do here is basically run in postFixup and emulate the same
 # behaviour as fixupOutputHooks because the setup hook for patchelf is run in
 # fixupOutput and the postFixup hook runs later.
-
-# The following could work (disabling patchelf rpath compression makes sense,
-# as we overwrite it ourselves for all the binaries).
-# BUT, changing phases breaks tools that rely on having a properly functioning
-# install after the fixupPhase.
-export dontPatchELF=1
-#fixupOutputHooks+=('autoPatchelf')
-
+#
 # shellcheck disable=SC2016
 # (Expressions don't expand in single quotes, use double quotes for that.)
 postFixupHooks+=('
diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 2e17750b9303..dd2d1936fcda 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -120,7 +120,8 @@ def populate_cache(initial, recursive=False):
                 with open_elf(path) as elf:
                     osabi = get_osabi(elf)
                     arch = get_arch(elf)
-                    rpath = [Path(p) for p in get_rpath(elf) if p and '$ORIGIN' not in p]
+                    rpath = [Path(p) for p in get_rpath(elf)
+                                     if p and '$ORIGIN' not in p]
                     lib_dirs += rpath
                     soname_cache[(path.name, arch)].append((path.parent, osabi))
 
@@ -154,8 +155,8 @@ def autoPatchelfFile(path, runtime_deps):
                       f" differs from target ({interpreter_arch})")
                 return
             elif not osabi_are_compatible(interpreter_osabi, file_osabi):
-                print(f"skipping {path} because its OS ABI ({file_osabi}) is not"
-                      f" compatible with target ({interpreter_osabi})")
+                print(f"skipping {path} because its OS ABI ({file_osabi}) is"
+                      f" not compatible with target ({interpreter_osabi})")
                 return
 
             print("searching for dependencies of", path)
@@ -232,19 +233,16 @@ def autoPatchelf(
             print(f"auto-patchelf could not satisfy dependency {dep} wanted by {path}")
 
     if missingDeps and not ignoreMissing:
-        sys.exit("""
-            auto-patchelf failed to find all the required dependencies.
-            Add the missing dependencies to --libs or use --ignore-missing.
-            """)
+        sys.exit('auto-patchelf failed to find all the required dependencies.\n'
+                 'Add the missing dependencies to --libs or use --ignore-missing.')
 
 
 def main():
     parser = argparse.ArgumentParser(
         prog="auto-patchelf",
-        description="""auto-patchelf tries as hard as possible to patch the\
-                    provided binary files by looking for compatible libraries\
-                    in the provided paths.
-                    """)
+        description='auto-patchelf tries as hard as possible to patch the'
+                    ' provided binary files by looking for compatible'
+                    'libraries in the provided paths.')
     parser.add_argument(
         "--ignore-missing",
         dest="ignoreMissing",
@@ -263,7 +261,8 @@ def main():
         help="Paths where libraries are searched for.")
     parser.add_argument(
         "--runtime-dependencies", nargs="*", type=Path,
-        help="Paths whose 'lib' dir will be added unconditionally to the runtime path of executables.")
+        help="Paths whose 'lib' dir will be added unconditionally to the"
+             "runtime path of executables.")
 
     print("automatically fixing dependencies for ELF files")
     args = parser.parse_args()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af463d1761f5..0a5025712e43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -143,11 +143,11 @@ with pkgs;
 
   autorestic = callPackage ../tools/backup/autorestic { };
 
-  autoPatchelfHook = makeSetupHook
-    { name = "auto-patchelf-hook"; deps = [ bintools ]; }
-    ../build-support/setup-hooks/auto-patchelf.sh;
+  #autoPatchelfHook = makeSetupHook
+  #  { name = "auto-patchelf-hook"; deps = [ bintools ]; }
+  #  ../build-support/setup-hooks/auto-patchelf.sh;
 
-  autoPatchelfPyHook = makeSetupHook
+  autoPatchelfHook = makeSetupHook
     { name = "auto-patchelf-py-hook";
       substitutions = {
         pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
