From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bintools-wrapper: move gcc LTO plugin population from binutils
Date: Sat, 27 Aug 2022 22:30:36 +0000
Message-ID: <188544.patch.30f980835899@nixpkgs.nixlore.dev>
In-Reply-To: <188544@nixpkgs.nixlore.dev>
References: <188544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188544/commits/30f980835899bebdda9b63a4f52902a05e5bf274
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: it's an incompletel wrap: we only populate plugin link for
`ld`, `strip` (existing wrappers) and `ar` (new wrapper).

If we go that route we'll need to wrap most binaries for GNU binutils
as almost all of them can detect plugin format and act on it accordingly:
`size`, `nm`, `ranlib`, `addr2line`.
---
 .../bintools-wrapper/default.nix              | 40 ++++++++++++++++++-
 .../gnu-binutils-ar-wrapper.sh                |  5 +++
 .../gnu-binutils-strip-wrapper.sh             |  1 +
 .../bintools-wrapper/ld-wrapper.sh            |  1 +
 .../tools/misc/binutils/default.nix           | 15 -------
 pkgs/stdenv/linux/make-bootstrap-tools.nix    |  4 --
 6 files changed, 45 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/build-support/bintools-wrapper/gnu-binutils-ar-wrapper.sh

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index b54983986dbe..a573520ef9a8 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -8,6 +8,7 @@
 { name ? ""
 , lib
 , stdenvNoCC
+, stdenv ? stdenvNoCC
 , bintools ? null, libc ? null, coreutils ? null, shell ? stdenvNoCC.shell, gnugrep ? null
 , netbsd ? null, netbsdCross ? null
 , sharedLibraryLoader ?
@@ -42,7 +43,6 @@ assert !(nativeLibc && noLibc);
 assert (noLibc || nativeLibc) == (libc == null);
 
 let
-  stdenv = stdenvNoCC;
   inherit (stdenv) hostPlatform targetPlatform;
 
   # Prefix for binaries. Customarily ends with a dash separator.
@@ -94,6 +94,15 @@ let
     then import ../expand-response-params { inherit (buildPackages) stdenv; }
     else "";
 
+  # We can install the link only if our compiler's host and target
+  # match GNU binutils' host and target.
+  gcc_lto_plugin_is_compatible =
+       (bintools.isGNU or false)
+    && stdenv.cc != null
+    && stdenv.cc.stdenv.hostPlatform == stdenv.hostPlatform
+    && stdenv.cc.stdenv.targetPlatform == stdenv.targetPlatform;
+  gcc_lto_plugin_path = "${stdenv.cc.cc}/libexec/gcc/${stdenv.targetPlatform.config}/${stdenv.cc.cc.version or "UNKNOWN"}/liblto_plugin.so";
+
 in
 
 stdenv.mkDerivation {
@@ -137,6 +146,8 @@ stdenv.mkDerivation {
 
   installPhase =
     ''
+      runHook preInstall
+
       mkdir -p $out/bin $out/nix-support
 
       wrap() {
@@ -167,7 +178,7 @@ stdenv.mkDerivation {
 
     # Create symlinks for rest of the binaries.
     + ''
-      for binary in objdump objcopy size strings as ar nm gprof dwp c++filt addr2line ranlib readelf elfedit; do
+      for binary in objdump objcopy size strings as nm gprof dwp c++filt addr2line ranlib readelf elfedit; do
         if [ -e $ldPath/${targetPrefix}''${binary} ]; then
           ln -s $ldPath/${targetPrefix}''${binary} $out/bin/${targetPrefix}''${binary}
         fi
@@ -187,6 +198,8 @@ stdenv.mkDerivation {
         [[ -e "$underlying" ]] || continue
         wrap ${targetPrefix}$variant ${./ld-wrapper.sh} $underlying
       done
+
+      runHook postInstall
     '';
 
   strictDeps = true;
@@ -199,6 +212,25 @@ stdenv.mkDerivation {
     ./setup-hook.sh
   ];
 
+  # Install linker plugin to make 'ar', 'ld' and friends auto-load
+  # linker plugin to handle LTO bytecode without explicit --plugin
+  # parameter.
+  #
+  # We can install the link only if our compiler's host and target
+  # match GNU binutils' host and target.
+  gnu_binutils_inject_plugin = lib.optionalString gcc_lto_plugin_is_compatible ''
+    if [ -d ${placeholder "out"}/lib/bfd-plugins ]; then
+      export BFD_PLUGINS_DIR="${placeholder "out"}/lib/bfd-plugins"
+    fi
+  '';
+
+  postInstall = lib.optionalString gcc_lto_plugin_is_compatible ''
+      if [ -e ${gcc_lto_plugin_path} ]; then
+        mkdir -p $out/lib/bfd-plugins
+        ln -s ${gcc_lto_plugin_path} $out/lib/bfd-plugins/
+      fi
+  '';
+
   postFixup =
     ##
     ## General libc support
@@ -209,6 +241,7 @@ stdenv.mkDerivation {
 
       echo "${libc_lib}" > $out/nix-support/orig-libc
       echo "${libc_dev}" > $out/nix-support/orig-libc-dev
+
     ''
 
     ##
@@ -306,6 +339,9 @@ stdenv.mkDerivation {
     + optionalString (bintools.isGNU or false) ''
       wrap ${targetPrefix}strip ${./gnu-binutils-strip-wrapper.sh} \
         "${bintools_bin}/bin/${targetPrefix}strip"
+      # TODO: also wrap: size, rescoff, nm, dlltool, coffdump, addr2line, ranlib, maybe others?
+      wrap ${targetPrefix}ar ${./gnu-binutils-ar-wrapper.sh} \
+        "${bintools_bin}/bin/${targetPrefix}ar"
     ''
 
     ###
diff --git a/pkgs/build-support/bintools-wrapper/gnu-binutils-ar-wrapper.sh b/pkgs/build-support/bintools-wrapper/gnu-binutils-ar-wrapper.sh
new file mode 100644
index 000000000000..f631390f5897
--- /dev/null
+++ b/pkgs/build-support/bintools-wrapper/gnu-binutils-ar-wrapper.sh
@@ -0,0 +1,5 @@
+#! @shell@
+# shellcheck shell=bash
+
+@gnu_binutils_inject_plugin@
+exec @prog@ "$@"
diff --git a/pkgs/build-support/bintools-wrapper/gnu-binutils-strip-wrapper.sh b/pkgs/build-support/bintools-wrapper/gnu-binutils-strip-wrapper.sh
index 5b5136e3d14c..6675579c9e65 100644
--- a/pkgs/build-support/bintools-wrapper/gnu-binutils-strip-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/gnu-binutils-strip-wrapper.sh
@@ -1,4 +1,5 @@
 #! @shell@
 # shellcheck shell=bash
 
+@gnu_binutils_inject_plugin@
 exec @prog@ --enable-deterministic-archives "$@"
diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 86a741602201..dc015c0dd398 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -249,6 +249,7 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
 fi
 
 PATH="$path_backup"
+@gnu_binutils_inject_plugin@
 # Old bash workaround, see above.
 @prog@ \
     ${extraBefore+"${extraBefore[@]}"} \
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index fd8092396a56..1aa717306d17 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -50,8 +50,6 @@ let
   #INFO: The targetPrefix prepended to binary names to allow multiple binuntils
   # on the PATH to both be usable.
   targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";
-
-  gcc_lto_plugin_path = "${stdenv.cc.cc}/libexec/gcc/${stdenv.targetPlatform.config}/${stdenv.cc.cc.version or "UNKNOWN"}/liblto_plugin.so";
 in
 
 stdenv.mkDerivation {
@@ -206,19 +204,6 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  # Install linker plugin to make 'ar', 'ld' and friends auto-load
-  # linker plugin to handle LTO bytecode without explicit --plugin
-  # parameter.
-  #
-  # We can install the link only if our compiler's host and target
-  # match binutils' host and target.
-  postInstall = lib.optionalString (   stdenv.cc.stdenv.hostPlatform == stdenv.hostPlatform
-                                    && stdenv.cc.stdenv.targetPlatform == stdenv.targetPlatform) ''
-    if [ -e ${gcc_lto_plugin_path} ]; then
-      ln -s ${gcc_lto_plugin_path} $out/lib/bfd-plugins/
-    fi
-  '';
-
   passthru = {
     inherit targetPrefix;
     hasGold = enableGold;
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index ec31aa42778d..c6112766781e 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -172,10 +172,6 @@ in with pkgs; rec {
           cp ${bootBinutils.out}/bin/$i $out/bin
         done
         cp -r '${lib.getLib binutils.bintools}'/lib/* "$out/lib/"
-        chmod -R u+w $out/lib
-        # remove link to gcc's lto plugin in binutils. Does not exist
-        # for cross-gcc.
-        rm -f "$out/lib/bfd-plugins/liblto_plugin.so"
 
         chmod -R u+w $out
 
