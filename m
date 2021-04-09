From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv: add option to change make command
Date: Fri, 09 Apr 2021 20:55:51 +0000
Message-ID: <118932.patch.3628b5579824@nixpkgs.nixlore.dev>
In-Reply-To: <118932@nixpkgs.nixlore.dev>
References: <118932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118932/commits/3628b55798240f18ad85bc4a37204325759deea3
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, when a package requires e.g. bmake, all the helpful stuff
stdenv implements around make has to be copied (as required by the
package).
---
 doc/stdenv/stdenv.chapter.md |  4 ++++
 pkgs/stdenv/generic/setup.sh | 16 ++++++++--------
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index b23c50e83644..c92b2a6a794c 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -497,6 +497,10 @@ The build phase is responsible for actually building the package (e.g. compiling
 
 Set to true to skip the build phase.
 
+##### `make` {#var-stdenv-make}
+
+The make command to run (useful if the package requires an alternate Make implementation like BSD make).
+
 ##### `makefile` {#var-stdenv-makefile}
 
 The file name of the Makefile.
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index a73474c952e5..13a9bc04d5b3 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1033,7 +1033,7 @@ buildPhase() {
         )
 
         echoCmd 'build flags' "${flagsArray[@]}"
-        make ${makefile:+-f $makefile} "${flagsArray[@]}"
+        ${make:-make} ${makefile:+-f $makefile} "${flagsArray[@]}"
         unset flagsArray
     fi
 
@@ -1052,9 +1052,9 @@ checkPhase() {
 
     if [[ -z "${checkTarget:-}" ]]; then
         #TODO(@oxij): should flagsArray influence make -n?
-        if make -n ${makefile:+-f $makefile} check >/dev/null 2>&1; then
+        if ${make:-make} -n ${makefile:+-f $makefile} check >/dev/null 2>&1; then
             checkTarget=check
-        elif make -n ${makefile:+-f $makefile} test >/dev/null 2>&1; then
+        elif ${make:-make} -n ${makefile:+-f $makefile} test >/dev/null 2>&1; then
             checkTarget=test
         fi
     fi
@@ -1073,7 +1073,7 @@ checkPhase() {
         )
 
         echoCmd 'check flags' "${flagsArray[@]}"
-        make ${makefile:+-f $makefile} "${flagsArray[@]}"
+        ${make:-make} ${makefile:+-f $makefile} "${flagsArray[@]}"
 
         unset flagsArray
     fi
@@ -1099,7 +1099,7 @@ installPhase() {
     )
 
     echoCmd 'install flags' "${flagsArray[@]}"
-    make ${makefile:+-f $makefile} "${flagsArray[@]}"
+    ${make:-make} ${makefile:+-f $makefile} "${flagsArray[@]}"
     unset flagsArray
 
     runHook postInstall
@@ -1193,7 +1193,7 @@ installCheckPhase() {
         echo "no Makefile or custom installCheckPhase, doing nothing"
     #TODO(@oxij): should flagsArray influence make -n?
     elif [[ -z "${installCheckTarget:-}" ]] \
-       && ! make -n ${makefile:+-f $makefile} ${installCheckTarget:-installcheck} >/dev/null 2>&1; then
+       && ! ${make:-make} -n ${makefile:+-f $makefile} ${installCheckTarget:-installcheck} >/dev/null 2>&1; then
         echo "no installcheck target in ${makefile:-Makefile}, doing nothing"
     else
         # Old bash empty array hack
@@ -1207,7 +1207,7 @@ installCheckPhase() {
         )
 
         echoCmd 'installcheck flags' "${flagsArray[@]}"
-        make ${makefile:+-f $makefile} "${flagsArray[@]}"
+        ${make:-make} ${makefile:+-f $makefile} "${flagsArray[@]}"
         unset flagsArray
     fi
 
@@ -1225,7 +1225,7 @@ distPhase() {
     )
 
     echo 'dist flags: %q' "${flagsArray[@]}"
-    make ${makefile:+-f $makefile} "${flagsArray[@]}"
+    ${make:-make} ${makefile:+-f $makefile} "${flagsArray[@]}"
 
     if [ "${dontCopyDist:-0}" != 1 ]; then
         mkdir -p "$out/tarballs"
