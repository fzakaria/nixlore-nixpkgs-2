From: "Andrew Brooks" <andrew.brooks@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] tcl: use double square brackets consistently in tcl package hook
Date: Sun, 23 May 2021 02:27:45 +0000
Message-ID: <124095.patch.4b5d85bf4433@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095/commits/4b5d85bf4433d41598b2e5d6c59c131f4ad0d049
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/tcl/tcl-package-hook.sh | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/tcl-package-hook.sh b/pkgs/development/interpreters/tcl/tcl-package-hook.sh
index f729096a36e6..747783cb1c27 100644
--- a/pkgs/development/interpreters/tcl/tcl-package-hook.sh
+++ b/pkgs/development/interpreters/tcl/tcl-package-hook.sh
@@ -5,11 +5,11 @@
 # Add a directory to TCLLIBPATH, provided that it exists
 _addToTclLibPath() {
     local tclPkg="$1"
-    if [ -z "$tclPkg" ]; then
+    if [[ -z "$tclPkg" ]]; then
         return
     fi
 
-    if [ ! -d "$tclPkg" ]; then
+    if [[ ! -d "$tclPkg" ]]; then
         >&2 echo "can't add $tclPkg to TCLLIBPATH; that directory doesn't exist"
         exit 1
     fi
@@ -18,7 +18,7 @@ _addToTclLibPath() {
         tclPkg="{$tclPkg}"
     fi
 
-    if [ -z "${TCLLIBPATH-}" ]; then
+    if [[ -z "${TCLLIBPATH-}" ]]; then
         export TCLLIBPATH="$tclPkg"
     else
         if [[ "$TCLLIBPATH" != *"$tclPkg "* && "$TCLLIBPATH" != *"$tclPkg" ]]; then
@@ -30,7 +30,7 @@ _addToTclLibPath() {
 # Locate any directory containing an installed pkgIndex file
 findInstalledTclPkgs() {
     local -r newLibDir="${!outputLib}/lib"
-    if [ ! -d "$newLibDir" ]; then
+    if [[ ! -d "$newLibDir" ]]; then
         >&2 echo "Assuming no loadable tcl packages installed ($newLibDir does not exist)"
         return
     fi
@@ -39,13 +39,13 @@ findInstalledTclPkgs() {
 
 # Wrap any freshly-installed binaries and set up their TCLLIBPATH
 wrapTclBins() {
-    if [ -z "${TCLLIBPATH-}" ]; then
+    if [[ -z "${TCLLIBPATH-}" ]]; then
         echo "skipping automatic Tcl binary wrapping (nothing to do)"
         return
     fi
 
     local -r tclBinsDir="${!outputBin}/bin"
-    if [ ! -d "$tclBinsDir" ]; then
+    if [[ ! -d "$tclBinsDir" ]]; then
         echo "No outputBin found, not using any TCLLIBPATH wrapper"
         return
     fi
