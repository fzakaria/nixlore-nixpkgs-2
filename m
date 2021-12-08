From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] autoPatchelfHook: Improve compatibility with bash version
Date: Wed, 08 Dec 2021 22:09:37 +0000
Message-ID: <149731.patch.03b9396c483c@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/03b9396c483c086fda0ba74a2c68dfa40083912b
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/auto-patchelf-py.sh           | 14 +++++------
 .../setup-hooks/auto-patchelf.py              | 23 ++++++++++++++++---
 2 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
index 59bb540891f4..ac5ab341613e 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
@@ -51,13 +51,13 @@ autoPatchelf() {
         esac
     done
 
-    @pythonInterpreter@ @py_script@                         \
-        ${norecurse:+--no-recurse}                           \
-        ${autoPatchelfIgnoreMissingDeps:+--ignore-missing}  \
-        --paths "$@"                                        \
-        --libs "${autoPatchelfLibs[@]}"                     \
-               "${extraAutoPatchelfLibs[@]}"                \
-        --runtime-dependencies "${runtimeDependencies[@]}"
+    @pythonInterpreter@ @py_script@                                 \
+        ${norecurse:+--no-recurse}                                  \
+        ${autoPatchelfIgnoreMissingDeps:+--ignore-missing}          \
+        --paths "$@"                                                \
+        --libs "${autoPatchelfLibs[@]}"                             \
+               "${extraAutoPatchelfLibs[@]}"                        \
+        --runtime-dependencies "${runtimeDependencies[@]/%//lib}"
 
     # clear the extra set for the next invocation
     extraAutoPatchelfLibs=()
diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index dd2d1936fcda..5047ce202108 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -161,17 +161,35 @@ def autoPatchelfFile(path, runtime_deps):
 
             print("searching for dependencies of", path)
             dependencies = list(map(Path, get_dependencies(elf)))
+            file_rpath = ':'.join(get_rpath(elf))
 
     except ELFError:
         return
 
+    # At this point we do not use elftools anymore. As there may be a slight
+    # mismatch in how elftools and patchelf interpret ELF files, We want to
+    # make sure that they agree on the values read, and that patchelf does not
+    # choke on reading the file. This ensures compatibility with the bash
+    # autoPatchelf script which relied only on patchelf and ignored files that
+    # it could no understand.
+    res = subprocess.run(
+            ["patchelf", "--print-rpath", path.as_posix()],
+            capture_output=True,
+            text=True)
+    if res.returncode != 0:
+        return
+    patchelf_rpath = res.stdout.strip()
+    if file_rpath != patchelf_rpath:
+        print(f"Rpath detection mismatch: elftools found {file_rpath}"
+              f" while patchelf found {patchelf_rpath}")
+
     rpath = []
     if file_is_executable:
         print("setting interpreter of", path)
         subprocess.run(
                 ["patchelf", "--set-interpreter", interpreter_path.as_posix(), path.as_posix()],
                 check=True)
-        rpath += [path / 'lib' for path in runtime_deps]
+        rpath += runtime_deps
 
     # This ensures that we get the output of all missing dependencies
     # instead of failing at the first one, because it's more useful when
@@ -261,8 +279,7 @@ def main():
         help="Paths where libraries are searched for.")
     parser.add_argument(
         "--runtime-dependencies", nargs="*", type=Path,
-        help="Paths whose 'lib' dir will be added unconditionally to the"
-             "runtime path of executables.")
+        help="Paths to prepend to the runtime path of executable binaries.")
 
     print("automatically fixing dependencies for ELF files")
     args = parser.parse_args()
