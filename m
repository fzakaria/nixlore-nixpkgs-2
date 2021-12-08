From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] autoPatchelfHook: Handle runtimeDependencies as the bare string it is
Date: Wed, 08 Dec 2021 22:09:43 +0000
Message-ID: <149731.patch.abf667e9a11c@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/abf667e9a11c22881ed591c12cb5a11244cf072a
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/auto-patchelf-py.sh              | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
index ac5ab341613e..c18cd5d703e3 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
@@ -38,7 +38,6 @@ addAutoPatchelfSearchPath() {
 
 autoPatchelf() {
     local norecurse
-
     while [ $# -gt 0 ]; do
         case "$1" in
             --) shift; break;;
@@ -51,13 +50,14 @@ autoPatchelf() {
         esac
     done
 
-    @pythonInterpreter@ @py_script@                                 \
-        ${norecurse:+--no-recurse}                                  \
-        ${autoPatchelfIgnoreMissingDeps:+--ignore-missing}          \
-        --paths "$@"                                                \
-        --libs "${autoPatchelfLibs[@]}"                             \
-               "${extraAutoPatchelfLibs[@]}"                        \
-        --runtime-dependencies "${runtimeDependencies[@]/%//lib}"
+    local runtimeDependenciesArray=($runtimeDependencies)
+    @pythonInterpreter@ @py_script@                                     \
+        ${norecurse:+--no-recurse}                                      \
+        ${autoPatchelfIgnoreMissingDeps:+--ignore-missing}              \
+        --paths "$@"                                                    \
+        --libs "${autoPatchelfLibs[@]}"                                 \
+               "${extraAutoPatchelfLibs[@]}"                            \
+        --runtime-dependencies "${runtimeDependenciesArray[@]/%//lib}"
 
     # clear the extra set for the next invocation
     extraAutoPatchelfLibs=()
