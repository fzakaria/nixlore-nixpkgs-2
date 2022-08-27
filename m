From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] binutils-unwrapped: install gcc LTO plugin
Date: Sat, 27 Aug 2022 22:30:34 +0000
Message-ID: <188544.patch.aa973252faaf@nixpkgs.nixlore.dev>
In-Reply-To: <188544@nixpkgs.nixlore.dev>
References: <188544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188544/commits/aa973252faaf31ed04e4b855b7c464d7e604a744
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change binutils was not able to handle LTO bytecode without
explicit plugin being passed:

    $ touch a.c && gcc -flto -fPIC -c a.c -o a.o && ar cr a.a a.o
    ar: a.o: plugin needed to handle lto object

After the change binutils can now handle LTO bytecode and build valid
indices:

    $ touch a.c && gcc -flto -fPIC -c a.c -o a.o && ar cr a.a a.o
    <ok>

The change fixes LTO build of sway:

    $ nix build --impure --expr 'with import ./. {}; sway-unwrapped.overrideAttrs (oa: { NIX_CFLAGS_COMPILE = "-flto=auto"; NIX_CFLAGS_LINK = "-flto=auto"; })
---
 pkgs/development/tools/misc/binutils/default.nix | 15 +++++++++++++++
 pkgs/stdenv/linux/make-bootstrap-tools.nix       |  4 ++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index fb891c67da40..29f17148283b 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -50,6 +50,8 @@ let
   #INFO: The targetPrefix prepended to binary names to allow multiple binuntils
   # on the PATH to both be usable.
   targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";
+
+  gcc_lto_plugin_path = "${stdenv.cc.cc}/libexec/gcc/${stdenv.targetPlatform.config}/${stdenv.cc.cc.version or "UNKNOWN"}/liblto_plugin.so";
 in
 
 stdenv.mkDerivation {
@@ -201,6 +203,19 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
+  # Install linker plugin to make 'ar', 'ld' and friends auto-load
+  # linker plugin to handle LTO bytecode without explicit --plugin
+  # parameter.
+  #
+  # We can install the link only if our compiler's host and target
+  # match binutils' host and target.
+  postInstall = lib.optionalString (   stdenv.cc.stdenv.hostPlatform == stdenv.hostPlatform
+                                    && stdenv.cc.stdenv.targetPlatform == stdenv.targetPlatform) ''
+    if [ -e ${gcc_lto_plugin_path} ]; then
+      ln -s ${gcc_lto_plugin_path} $out/lib/bfd-plugins/
+    fi
+  '';
+
   passthru = {
     inherit targetPrefix;
     hasGold = enableGold;
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index c6112766781e..ec31aa42778d 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -172,6 +172,10 @@ in with pkgs; rec {
           cp ${bootBinutils.out}/bin/$i $out/bin
         done
         cp -r '${lib.getLib binutils.bintools}'/lib/* "$out/lib/"
+        chmod -R u+w $out/lib
+        # remove link to gcc's lto plugin in binutils. Does not exist
+        # for cross-gcc.
+        rm -f "$out/lib/bfd-plugins/liblto_plugin.so"
 
         chmod -R u+w $out
 
