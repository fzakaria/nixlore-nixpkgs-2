From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] Fix issues discovered during tests
Date: Wed, 08 Dec 2021 22:09:34 +0000
Message-ID: <149731.patch.f130f13c3346@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/f130f13c3346bf74927ed44b84e9d8b5e85e48cf
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/auto-patchelf-py.sh           |   4 +-
 .../setup-hooks/auto-patchelf.py              | 358 +++++++++---------
 2 files changed, 178 insertions(+), 184 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
index f7b97abf5255..8911f92a5de5 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
@@ -52,12 +52,12 @@ autoPatchelf() {
     done
 
     @pythonInterpreter@ @py_script@                         \
-        ${norecurse:+--norecurse}                           \
+        ${norecurse:+--no-recurse}                           \
         ${autoPatchelfIgnoreMissingDeps:+--ignore-missing}  \
         --paths "$@"                                        \
         --libs "${autoPatchelfLibs[@]}"                     \
                "${extraAutoPatchelfLibs[@]}"                \
-        --runtimeDependencies "${runtimeDependencies[@]}"
+        --runtime-dependencies "${runtimeDependencies[@]}"
 
     # clear the extra set for the next invocation
     extraAutoPatchelfLibs=()
diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index b749c091fef3..87e88804f2c8 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -6,6 +6,9 @@ from elftools.elf.elffile import ELFFile
 from elftools.elf.enums import ENUM_E_TYPE, ENUM_EI_OSABI
 from collections import defaultdict
 from contextlib import contextmanager
+from typing import Tuple
+from pathlib import Path, PurePath
+from itertools import chain
 
 import argparse
 import os
@@ -13,106 +16,76 @@ import pprint
 import subprocess
 import sys
 
-'''
-Algorithm
-=========
-
-- for each SOFile in (recursive) dirs
-  - for each missing lib (that is not yet found in its RPATH)
-    - Look it up in
-      - The global, provided, search path
-      - The _recursive_ RPATH of included libraries
-    - Check binary compatibility
-    - Add it to the extra RPATH
-  - Write the completed RPATH to the SOFile (and trim it !)
-
-API
-===
-
-Take two argument collections:
-    - A list of .../lib/ dirs to augment RPATHS
-    - A set of paths (recursively) containing the SOFiles to patch
-A `recursive` flag
-
-Purpose
-=======
-
-- Autodetect dependencies, instead of manually patching each binary
-- Restrict RPATHs to the minimum needed paths
-- Detect missing dependencies
-- Keep everything simple by bundling a lot of common dependencies by default
-
-A major concern is that it may be more efficient to just patch RPATH to
-a fixed value. Provided that such a value can be easily forged and validated.
-'''
 
 @contextmanager
-def openELF(path):
-    with path.open('rb'):
+def open_elf(path):
+    with path.open('rb') as stream:
         yield ELFFile(stream)
 
-def isExecutable(elf):
-    # For dynamically linked ELF files it would be enough to check just for the
-    # INTERP section. However, we won't catch statically linked executables as
-    # they only have an ELF type of EXEC but no INTERP.
+
+def is_executable(elf):
+    # For dynamically linked ELF files it would be enough to check just
+    # for the INTERP section. However, we won't catch statically linked
+    # executables as they only have an ELF type of EXEC but no INTERP.
     #
-    # So what we do here is just check whether *either* the ELF type is EXEC
-    # *or* there is an INTERP section. This also catches position-independent
-    # executables, as they typically have an INTERP section but their ELF type
-    # is DYN.
-    return elf.header["e_type"] == 'ET_EXEC' or elf.get_section_by_name(".interp")
+    # So what we do here is just check whether *either* the ELF type is
+    # EXEC *or* there is an INTERP section. This also catches
+    # position-independent executables, as they typically have an INTERP
+    # section but their ELF type is DYN.
+    return (elf.header["e_type"] == 'ET_EXEC'
+            or elf.get_section_by_name(".interp"))
 
-def getDepsFromElfBinary(elf):
-    #if section := elf.get_section_by_name('.dynamic')
-    #    yield from enumerate_needed(section);
-    # does not always work ! (why ??)
 
+def get_dependencies(elf):
     for section in elf.iter_sections():
         if isinstance(section, DynamicSection):
-            if section.name != ".dynamic":
-                print("Hu hoo: found you >{}<".format(section.name))
             for tag in section.iter_tags('DT_NEEDED'):
                 yield tag.needed
-            # break ? There _should_ only be one. Not too sure anymore at this point.
+            break
+
 
-def getRpathFromElfBinary(elf):
-    if section := elf.get_section_by_name('.dynamic'):
-        for tag in section.iter_tags('DT_RUNPATH'):
-            return tag.runpath.split(':')
+def get_rpath(elf):
+    for section in elf.iter_sections():
+        if isinstance(section, DynamicSection):
+            for tag in section.iter_tags('DT_RUNPATH'):
+                return tag.runpath.split(':')
 
-        for tag in section.iter_tags('DT_RPATH'):
-            return tag.rpath.split(':')
+            for tag in section.iter_tags('DT_RPATH'):
+                return tag.rpath.split(':')
 
     return []
 
-def getBinArch(elf):
+
+def get_arch(elf):
     return elf.get_machine_arch()
 
-def getBinOsabi(elf):
+
+def get_osabi(elf):
     return elf.header["e_ident"]["EI_OSABI"]
 
-# Tests whether two OS ABIs are compatible, taking into account the generally
-# accepted compatibility of SVR4 ABI with other ABIs.
-def is_abi_compatible(wanted, got):
+
+# Tests whether two OS ABIs are compatible, taking into account the
+# generally accepted compatibility of SVR4 ABI with other ABIs.
+def osabi_are_compatible(wanted, got):
     if not wanted or not got:
-        # One of the types couldn't be detected, so as a fallback we'll assume
-        # they're compatible.
+        # One of the types couldn't be detected, so as a fallback we'll
+        # assume they're compatible.
         return True
 
     # Generally speaking, the base ABI (0x00), which is represented by
-    # readelf(1) as "UNIX - System V", indicates broad compatibility with other
-    # ABIs.
+    # readelf(1) as "UNIX - System V", indicates broad compatibility
+    # with other ABIs.
     #
     # TODO: This isn't always true. For example, some OSes embed ABI
-    # compatibility into SHT_NOTE sections like .note.tag and .note.ABI-tag.
-    # It would be prudent to add these to the detection logic to produce better
-    # ABI information.
-    #print(wanted, got, ENUM_EI_OSABI)
+    # compatibility into SHT_NOTE sections like .note.tag and
+    # .note.ABI-tag.  It would be prudent to add these to the detection
+    # logic to produce better ABI information.
     if wanted == 'ELFOSABI_SYSV':
         return True
 
-    # Similarly here, we should be able to link against a superset of features,
-    # so even if the target has another ABI, this should be fine.
+    # Similarly here, we should be able to link against a superset of
+    # features, so even if the target has another ABI, this should be
+    # fine.
     if got == 'ELFOSABI_SYSV':
         return True
 
@@ -120,185 +93,206 @@ def is_abi_compatible(wanted, got):
     return wanted == got
 
 
-cachedPaths = set()
-sonameCache: defaultdict[Tuple[str, str], Tuple[Path, str]] = defaultdict(list)
+def glob(path, pattern, recursive):
+    return path.rglob(pattern) if recursive else path.glob(pattern)
+
 
-def populateCache(initial, recurse = False):
-    libDirs = list(initial)
+cached_paths = set()
+soname_cache = defaultdict(list)
 
-    while libDirs:
-        lib = libDirs.pop(0)
 
-        if not lib or '$ORIGIN' in lib: continue
-        if lib in cachedPaths: continue
+def populate_cache(initial, recursive=False):
+    lib_dirs = list(initial)
 
-        cachedPaths.add(lib)
+    while lib_dirs:
+        lib_dir = lib_dirs.pop(0)
+
+        if lib_dir in cached_paths:
+            continue
 
-        for path in lib.rglob('*.so*'):
-                try:
-                    with openELF(path) as elf:
-                        osabi = getBinOsabi(elf)
-                        arch = getBinArch(elf)
+        cached_paths.add(lib_dir)
 
-                        if rpath := getRpathFromElfBinary(elf):
-                            libDirs += rpath
+        for path in glob(lib_dir, "*.so*", recursive):
+            if not path.is_file():
+                continue
 
-                        sonameCache[(path.name, arch)].append( (root, osabi) )
-                        used = True
-                except ELFError:
-                    pass
-            if used:
-                print("found .so libs in", root)
+            try:
+                with open_elf(path) as elf:
+                    osabi = get_osabi(elf)
+                    arch = get_arch(elf)
+                    rpath = [Path(p) for p in get_rpath(elf) if p and '$ORIGIN' not in p]
+                    lib_dirs += rpath
+                    soname_cache[(path.name, arch)].append((path.parent, osabi))
 
-            if not recurse:
-                break
+            except ELFError:
+                # Not an ELF file in the right format
+                pass
 
 
-def findDependency(soname, arch, osabi):
-    for lib, libabi in sonameCache[(soname, arch)]:
-        if areBinOsabisCompatible(osabi, libabi):
+def findDependency(soname, soarch, soabi):
+    for lib, libabi in soname_cache[(soname, soarch)]:
+        if osabi_are_compatible(soabi, libabi):
             return lib
     return None
 
-def autoPatchelfFile(elf, runtimeDeps):
-    fileArch = getBinArch(elf)
-    fileOsabi = getBinOsabi(elf)
-    rpath = []
 
-    if interpreterArch != fileArch:
-        # Our target architecture is different than this file's architecture, so skip it.
-        print(f"skipping {elf.filename} because its architecture ({fileArch})"
-              f" differs from target ({interpreterArch})")
-        return
-    elif not areBinOsabisCompatible(interpreterOsabi, fileOsabi):
-        print(f"skipping {elf.filename} because its OS ABI ({fileOsabi}) is not"
-              f" compatible with target ({interpreterOsabi})")
-        return
+missingDeps = defaultdict(list)
 
-    if isExecutable(elf):
-        print("setting interpreter of", elf.filename)
-        subprocess.run(["patchelf", "--set-interpreter", interpreterPath, elf.filename], check = True)
-        rpath += [path / 'lib' for path in runtimeDeps]
 
-    print("searching for dependencies of", elf.filename)
+def autoPatchelfFile(path, runtime_deps):
     try:
-        missing = getDepsFromElfBinary(elf)
+        with open_elf(path) as elf:
+
+            file_arch = get_arch(elf)
+            file_osabi = get_osabi(elf)
+            file_is_executable = is_executable(elf)
+
+            if interpreter_arch != file_arch:
+                # Our target architecture is different than this file's
+                # architecture, so skip it.
+                print(f"skipping {path} because its architecture ({file_arch})"
+                      f" differs from target ({interpreter_arch})")
+                return
+            elif not osabi_are_compatible(interpreter_osabi, file_osabi):
+                print(f"skipping {path} because its OS ABI ({file_osabi}) is not"
+                      f" compatible with target ({interpreter_osabi})")
+                return
+
+            print("searching for dependencies of", path)
+            dependencies = list(map(Path, get_dependencies(elf)))
+
     except ELFError:
         return
 
-    # This ensures that we get the output of all missing dependencies instead
-    # of failing at the first one, because it's more useful when working on a
-    # new package where you don't yet know its dependencies.
-
-    for dep in missing:
-        if dep.is_absolute():
-            # This is an absolute path. If it exists, just use it. Otherwise,
-            # we probably want this to produce an error when checked (because
-            # just updating the rpath won't satisfy it).
-            if dep.is_file():
-                continue
-        elif os.path.isfile(os.path.join(libcLib, dep)):
-            # This library exists in libc, and will be correctly resolved by
-            # the linker.
+    rpath = []
+    if file_is_executable:
+        print("setting interpreter of", path)
+        subprocess.run(
+                ["patchelf", "--set-interpreter", interpreter_path.as_posix(), path.as_posix()],
+                check=True)
+        rpath += [path / 'lib' for path in runtime_deps]
+
+    # This ensures that we get the output of all missing dependencies
+    # instead of failing at the first one, because it's more useful when
+    # working on a new package where you don't yet know its
+    # dependencies.
+
+    for dep in dependencies:
+        if dep.is_absolute() and dep.is_file():
+            # This is an absolute path. If it exists, just use it.
+            # Otherwise, we probably want this to produce an error when
+            # checked (because just updating the rpath won't satisfy
+            # it).
+            continue
+        elif (libc_lib / dep).is_file():
+            # This library exists in libc, and will be correctly
+            # resolved by the linker.
             continue
 
-        if foundDependency := findDependency(dep, fileArch, fileOsabi):
+        if foundDependency := findDependency(dep.name, file_arch, file_osabi):
             rpath.append(foundDependency)
             print("    {} -> found: {}".format(dep, foundDependency))
         else:
+            missingDeps[path].append(dep)
             print("    {} -> not found!".format(dep))
-            yield dep
 
-    # dedup. Relies on dicts preserving insertion order. Python3.7+
-    rpath = ":".join(dict.fromkeys(rpath))
+    # Dedup the rpath
+    rpath = ":".join(dict.fromkeys(map(Path.as_posix, rpath)))
 
     if rpath:
         print("setting RPATH to:", rpath)
-        subprocess.run(["patchelf", "--set-rpath", rpath, elf.filename], check = True)
-
+        subprocess.run(
+                ["patchelf", "--set-rpath", rpath, path.as_posix()],
+                check=True)
 
-def walk(paths, recurse):
-    for path in paths:
-        for (dirpath, dirs, files) in os.walk(path):
-            for file in files:
-                fullPath = os.path.join(dirpath, file) # todo: normalize
-                yield fullPath
 
-            if not recurse:
-                break
+def autoPatchelf(
+        pathsToPatch,
+        libDirs,
+        runtime_deps,
+        recursive=True,
+        ignoreMissing=False):
 
-
-def autoPatchelf(pathsToPatch, libDirs, runtimeDeps, recurse = True, ignoreMissing = False):
     if not pathsToPatch:
-        sys.exit("no paths to patch, stopping.")
+        sys.exit("No paths to patch, stopping.")
 
     # Add all shared objects of the current output path to the cache,
     # before libDirs, so that they are chosen first in findDependency.
-    populateCache(pathsToPatch, recurse)
-    populateCache(libDirs)
+    populate_cache(pathsToPatch, recursive)
+    populate_cache(libDirs)
 
     missingDeps = {}
-    for path in chain.from_iterable(p.rglob('*') if recurse else p.glob('*')
-                                    for p in pathsToPatch):
-        if path.is_dir():
-            continue
-        try:
-            with openELF(path) as elf:
-                missing = list(autoPatchelfFile(elf, runtimeDeps))
-                if missing:
-                    missingDeps[path] = missing
-        except ELFError:
-            pass
+    for path in chain.from_iterable(glob(p, '*', recursive) for p in pathsToPatch):
+        if path.is_file():
+            autoPatchelfFile(path, runtime_deps)
 
     # Print a summary of the missing dependencies at the end
     for path, deps in missingDeps.items():
         for dep in deps:
-            print(f"autoPatchelfHook could not satisfy dependency {dep} wanted by {path}")
+            print(f"auto-patchelf could not satisfy dependency {dep} wanted by {path}")
 
     if missingDeps and not ignoreMissing:
         sys.exit("""
-            autoPatchelfHook failed to find all the required dependencies.
-            Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true.
+            auto-patchelf failed to find all the required dependencies.
+            Add the missing dependencies to --libs or use --ignore-missing.
             """)
 
+
 def main():
 
-    parser = argparse.ArgumentParser(prog="autoPatchelf.py",
-            description="""autoPatchelf tries as hard as possible to patch the provided\
-                    binary files by looking for compatible libraries in the provided paths.
+    parser = argparse.ArgumentParser(
+        prog="auto-patchelf",
+        description="""auto-patchelf tries as hard as possible to patch the\
+                    provided binary files by looking for compatible libraries\
+                    in the provided paths.
                     """)
-    parser.add_argument( "--ignore-missing", dest="ignoreMissing", action="store_true",
+    parser.add_argument(
+        "--ignore-missing",
+        dest="ignoreMissing",
+        action="store_true",
         help="Do not fail when some dependencies are not found.")
-    parser.add_argument( "--norecurse", dest="recurse", action="store_false",
+    parser.add_argument(
+        "--no-recurse",
+        dest="recursive",
+        action="store_false",
         help="Patch only the provided paths, and ignore their children")
-    parser.add_argument("--paths", nargs="*",
+    parser.add_argument(
+        "--paths", nargs="*", type=Path,
         help="Paths whose content needs to be patched.")
-    parser.add_argument("--libs", nargs="*",
+    parser.add_argument(
+        "--libs", nargs="*", type=Path,
         help="Paths where libraries are searched for.")
-    parser.add_argument("--runtimeDependencies", nargs="*",
+    parser.add_argument(
+        "--runtime-dependencies", nargs="*", type=Path,
         help="Paths whose 'lib' dir will be added unconditionally to the runtime path of executables.")
 
-    args = parser.parse_args()
     print("automatically fixing dependencies for ELF files")
+    args = parser.parse_args()
     pprint.pprint(vars(args))
 
-    autoPatchelf(args.paths, args.libs, args.runtimeDependencies, args.recurse, args.ignoreMissing)
+    autoPatchelf(
+        args.paths,
+        args.libs,
+        args.runtime_dependencies,
+        args.recursive,
+        args.ignoreMissing)
+
 
-interpreterPath = None
-interpreterOsabi = None
-interpreterArch = None
-libcLib = None
+interpreter_path = None
+interpreter_osabi = None
+interpreter_arch = None
+libc_lib = None
 
 if __name__ == "__main__":
     nix_support = Path(os.environ['NIX_BINTOOLS']) / 'nix-support'
     interpreter_path = Path((nix_support / 'dynamic-linker').read_text().strip())
     libc_lib = Path((nix_support / 'orig-libc').read_text().strip()) / 'lib'
 
-    with openELF(interpreterPath) as interpreter:
-        interpreterOsabi = getBinOsabi(interpreter)
-        interpreterArch = getBinArch(interpreter)
+    with open_elf(interpreter_path) as interpreter:
+        interpreter_osabi = get_osabi(interpreter)
+        interpreter_arch = get_arch(interpreter)
 
-    if interpreterArch and interpreterOsabi and interpreterPath and libcLib:
+    if interpreter_arch and interpreter_osabi and interpreter_path and libc_lib:
         main()
     else:
         sys.exit("Failed to parse dynamic linker (ld) properties.")
