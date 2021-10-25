From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] stdenv: set failglob
Date: Mon, 25 Oct 2021 13:44:45 +0000
Message-ID: <142860.patch.54e699d35942@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/54e699d35942072881f82fad496ed528902f9846
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/setup-hook.sh        | 4 ++++
 pkgs/build-support/setup-hooks/multiple-outputs.sh       | 8 ++++++++
 pkgs/development/compilers/gcc/builder.sh                | 5 +++++
 pkgs/development/interpreters/python/cpython/default.nix | 4 ++++
 pkgs/development/libraries/zlib/default.nix              | 2 +-
 pkgs/stdenv/generic/setup.sh                             | 2 +-
 6 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 7e9547b96c25..d3e65cda3cf9 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -22,10 +22,14 @@ bintoolsWrapper_addLDVars () {
         # Python and Haskell packages often only have directories like $out/lib/ghc-8.4.3/ or
         # $out/lib/python3.6/, so having them in LDFLAGS just makes the linker search unnecessary
         # directories and bloats the size of the environment variable space.
+        shopt -u failglob
+        shopt -s nullglob
         local -a glob=( $1/lib/lib* )
         if [ "${#glob[*]}" -gt 0 ]; then
             export NIX_LDFLAGS${role_post}+=" -L$1/lib"
         fi
+        shopt -u nullglob
+        shopt -s failglob
     fi
 }
 
diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index bfa47e3b20e1..40861b9c1f25 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -97,6 +97,8 @@ moveToOutput() {
     for output in $outputs; do
         if [ "${!output}" = "$dstOut" ]; then continue; fi
         local srcPath
+        shopt -u failglob
+        shopt -s nullglob
         for srcPath in "${!output}"/$patt; do
             # apply to existing files/dirs, *including* broken symlinks
             if [ ! -e "$srcPath" ] && [ ! -L "$srcPath" ]; then continue; fi
@@ -130,6 +132,8 @@ moveToOutput() {
                     2> /dev/null || true # doesn't ignore failure for some reason
             fi
         done
+        shopt -u nullglob
+        shopt -s failglob
     done
 }
 
@@ -158,10 +162,14 @@ _multioutDevs() {
     moveToOutput share/aclocal "${!outputDev}"
     # don't move *.la, as libtool needs them in the directory of the library
 
+    shopt -u failglob
+    shopt -s nullglob
     for f in "${!outputDev}"/{lib,share}/pkgconfig/*.pc; do
         echo "Patching '$f' includedir to output ${!outputInclude}"
         sed -i "/^includedir=/s,=\${prefix},=${!outputInclude}," "$f"
     done
+    shopt -u nullglob
+    shopt -s failglob
 }
 
 # Make the "dev" propagate other outputs needed for development.
diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index e6d41d7b29ab..5dc375bd8d54 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -273,8 +273,13 @@ postInstall() {
         done
     fi
 
+    # On darwin include-fixed/root doesn't exist
+    shopt -u failglob
+    shopt -s nullglob
     # Get rid of some "fixed" header files
     rm -rfv $out/lib/gcc/*/*/include-fixed/{root,linux}
+    shopt -u nullglob
+    shopt -s failglob
 
     # Replace hard links for i686-pc-linux-gnu-gcc etc. with symlinks.
     for i in $out/bin/*-gcc*; do
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 7a2a79b8cfed..d6150be941b7 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -406,9 +406,13 @@ in with passthru; stdenv.mkDerivation {
     # Get rid of retained dependencies on -dev packages, and remove
     # some $TMPDIR references to improve binary reproducibility.
     # Note that the .pyc file of _sysconfigdata.py should be regenerated!
+    shopt -u failglob
+    shopt -s nullglob
     for i in $out/lib/${libPrefix}/_sysconfigdata*.py $out/lib/${libPrefix}/config-${sourceVersion.major}${sourceVersion.minor}*/Makefile; do
        sed -i $i -e "s|$TMPDIR|/no-such-path|g"
     done
+    shopt -u nullglob
+    shopt -s failglob
 
     # Further get rid of references. https://github.com/NixOS/nixpkgs/issues/51668
     find $out/lib/python*/config-* -type f -print -exec nuke-refs ${keep-references} '{}' +
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 8d7cb3a48c88..90ddc8f162a0 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (rec {
     # Darwin; others time it installs as a .dylib.  I haven't yet figured out
     # what causes this difference.
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for file in $out/lib/*.so* $out/lib/*.dylib* ; do
+    for file in $out/lib/*.dylib* ; do
       ${stdenv.cc.bintools.targetPrefix}install_name_tool -id "$file" $file
     done
   ''
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 2951813c0f71..1534bb5be3d2 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1,6 +1,6 @@
 set -eu
 set -o pipefail
-shopt -s inherit_errexit
+shopt -s inherit_errexit failglob
 
 if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 4 ]]; then
     echo "Detected Bash version that isn't supported by Nixpkgs (${BASH_VERSION})"
