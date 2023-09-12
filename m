From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] we have achieved nix
Date: Tue, 12 Sep 2023 18:29:00 +0000
Message-ID: <254801.patch.44dd1a794fcc@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/44dd1a794fccc1f636f970862e59eea8341fe731
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       |  2 -
 .../build-rust-package/freebsd-ldflags.sh     |  7 --
 .../compilers/llvm/15/llvm/default.nix        |  8 ++
 pkgs/development/compilers/rust/cargo.nix     |  9 +-
 pkgs/stdenv/freebsd/default.nix               | 84 ++++++-------------
 pkgs/stdenv/freebsd/unpack-source.sh          |  2 +-
 pkgs/tools/package-management/nix/common.nix  |  8 +-
 pkgs/tools/package-management/nix/default.nix |  4 +
 .../nix/patches/FreeBSD-configure.ac.patch    | 14 ++++
 .../patches/FreeBSD-tests-restricted.sh.patch | 11 +++
 10 files changed, 75 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/build-support/rust/build-rust-package/freebsd-ldflags.sh
 create mode 100644 pkgs/tools/package-management/nix/patches/FreeBSD-configure.ac.patch
 create mode 100644 pkgs/tools/package-management/nix/patches/FreeBSD-tests-restricted.sh.patch

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 6b89dc5c3b23..cf2ddbd084b8 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -123,8 +123,6 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
     cargoInstallHook
     cargoSetupHook
     rustc
-  ] ++ lib.optionals stdenv.isFreeBSD [
-    ./freebsd-ldflags.sh
   ];
 
   buildInputs = buildInputs
diff --git a/pkgs/build-support/rust/build-rust-package/freebsd-ldflags.sh b/pkgs/build-support/rust/build-rust-package/freebsd-ldflags.sh
deleted file mode 100644
index 0f2d4444baa4..000000000000
--- a/pkgs/build-support/rust/build-rust-package/freebsd-ldflags.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-# FreeBSD requires using --allow-shlib-undefined most of the time in order to link with libc,
-# due to some exports (notably environ) not actually being provided by libc but instead being
-# transitive dependencies to ld-elf.so (?)
-# rust packages seem to sometimes use symbol linkage visibility that gcc rejects under
-# --allow-shlib-undefined, so we must turn it off. We pray that nobody uses environ from rust code.
-echo "HELLO HACKERS @suffixSalt@"  # TODO remove
-export NIX_LDFLAGS_@suffixSalt@="$NIX_LDFLAGS_@suffixSalt@ --no-allow-shlib-undefined"
diff --git a/pkgs/development/compilers/llvm/15/llvm/default.nix b/pkgs/development/compilers/llvm/15/llvm/default.nix
index 0b9e83259b2c..558016de4f92 100644
--- a/pkgs/development/compilers/llvm/15/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/15/llvm/default.nix
@@ -254,6 +254,14 @@ in stdenv.mkDerivation (rec {
   '' + optionalString (stdenv.hostPlatform.system == "armv6l-linux") ''
     # Seems to require certain floating point hardware (NEON?)
     rm test/ExecutionEngine/frem.ll
+  '' + optionalString stdenv.isFreeBSD ''
+    # TODO: Why does this test fail on FreeBSD?
+    # It seems to reference /usr/local/lib/libfile.a, which is clearly a problem.
+    rm test/tools/llvm-libtool-darwin/L-and-l.test
+
+    # This test fails for the same reason it fails on MacOS, but the fix is
+    # not trivial to apply.
+    rm test/ExecutionEngine/Interpreter/intrinsics.ll
   '' + ''
     patchShebangs test/BugPoint/compile-custom.ll.py
   '';
diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 1bc1777acd47..acabc680cc5f 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -48,17 +48,20 @@ rustPlatform.buildRustPackage.override {
   # when cross-compiling.
   #
   # [1]: https://github.com/rust-lang/compiler-team/issues/422
-  postPatch = lib.optionalString (with stdenv.buildPlatform; isMusl && !isStatic) ''
+  postPatch = lib.optionalString (with stdenv.buildPlatform; isMusl && !isStatic) (
+    let stdenv = pkgsBuildHost.stdenvNoAllowShlibUndefined; in
+  ''
     mkdir -p .cargo
     cat <<EOF >> .cargo/config
     [host]
+    # I am begging you to acknowledge me: ${stdenv.name}
     rustflags = "-C target-feature=-crt-static"
-    linker = "${pkgsBuildHost.stdenv.cc}/bin/${pkgsBuildHost.stdenv.cc.targetPrefix}cc"
+    linker = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
     [unstable]
     host-config = true
     target-applies-to-host = true
     EOF
-  '';
+  '');
 
   # changes hash of vendor directory otherwise
   dontUpdateAutotoolsGnuConfigScripts = true;
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index c2ee50bf9585..c41c28ddc904 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -306,62 +306,6 @@ in
       };
   })
 
-  (prevStage: rec {
-    inherit config overlays;
-
-    stdenv = import ../generic rec {
-      name = "stdenv-freebsd-boot-2";
-      inherit config;
-      extraNativeBuildInputs = [./unpack-source.sh];
-      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz (
-              prevStage.stdenv.mkDerivation {
-                name = "freebsd-cp";
-                fbworld = prevStage.fbworld.corebin;
-                phases = [ "installPhase" ];
-                installPhase = ''
-                  mkdir -p $out/bin
-                  cp $fbworld/bin/cp $out/bin/freebsd-cp
-                '';
-              }
-          ) ];
-      inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
-      shell = "${prevStage.bash}/bin/bash";
-      cc = import ../../build-support/cc-wrapper ({
-        inherit lib;
-        name = "stdenv-freebsd-boot-2-cc-wrapper";
-        stdenvNoCC = prevStage.stdenv;
-        cc = prevStage.fbworld.cc;
-        libc = prevStage.fbworld.lib;
-        coreutils = prevStage.coreutils;
-        gnugrep = prevStage.gnugrep;
-        nativeTools = false;
-        nativeLibc = false;
-        isClang = true;
-        bintools = import ../../build-support/bintools-wrapper {
-          inherit lib;
-          stdenvNoCC = prevStage.stdenv;
-          name = "stdenv-freebsd-boot-2-bintools-wrapper";
-          libc = prevStage.fbworld.lib;
-          propagateDoc = false;
-          nativeTools = false;
-          nativeLibc = false;
-          bintools = prevStage.bintools-unwrapped;
-          coreutils = prevStage.coreutils;
-          gnugrep = prevStage.gnugrep;
-        };
-      });
-      fetchurlBoot = import ../../build-support/fetchurl {
-        inherit lib;
-        stdenvNoCC = stdenv;
-        curl = prevStage.curl;
-      };
-      overrides = self: super: {
-        inherit (prevStage) fbworld bash;
-        libkrb5 = prevStage.fbworld // { override = _: prevStage.fbworld; };
-      };
-    };
-  })
-
   (prevStage: rec {
     inherit config overlays;
 
@@ -386,16 +330,38 @@ in
         setupHooks = super.setupHooks ++ [ ./cc-wrapper-setup-hook-hook.sh ];
         gnused = prevStage.gnused;
       })).override {
-        nixSupport = { cc-ldflags = "--allow-shlib-undefined"; };
+        nixSupport = {
+          cc-ldflags = "--allow-shlib-undefined";
+          libcxx-cxxflags = "-isystem ${prevStage.fbworld}/usr/include/c++/v1";
+        };
       };
       fetchurlBoot = import ../../build-support/fetchurl {
         inherit lib;
         stdenvNoCC = stdenv;
         curl = prevStage.curl;
       };
-      overrides = self: super: {
-        inherit (prevStage) fbworld bash;
+      overrides = self: super: let
+          stdenvNoAllow = stdenv.override {
+            cc = (prevStage.gcc.overrideAttrs (self: super: {
+              #name = "based-cc";
+              setupHooks = super.setupHooks ++ [ ./cc-wrapper-setup-hook-hook.sh ];
+              gnused = prevStage.gnused;
+            }));
+          };
+      in {
+        inherit (prevStage) fbworld coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash gzip bzip2 xz;
         libkrb5 = prevStage.fbworld // { override = _: prevStage.fbworld; };
+        shadow = prevStage.fbworld.corebin;
+        # FreeBSD requires using --allow-shlib-undefined most of the time in order to link with libc,
+        # due to some exports (notably environ) not actually being provided by libc but instead being
+        # transitive dependencies to ld-elf.so (?)
+        # rust packages seem to sometimes use symbol linkage visibility that gcc rejects under
+        # --allow-shlib-undefined, so we must turn it off
+        # We must FURTHER not just use --no-allow-shlib-undefined, because rustc (?) will sometimes
+        # add it explicity
+        makeRustPlatform = super.makeRustPlatform.override {
+          callPackage = super.newScope { stdenv = stdenvNoAllow; buildPackages = super.buildPackages // { stdenv = stdenvNoAllow; }; };
+        };
       };
       preHook =
         ''
diff --git a/pkgs/stdenv/freebsd/unpack-source.sh b/pkgs/stdenv/freebsd/unpack-source.sh
index 7dd03110fb13..18bdc17edb1e 100644
--- a/pkgs/stdenv/freebsd/unpack-source.sh
+++ b/pkgs/stdenv/freebsd/unpack-source.sh
@@ -17,7 +17,7 @@ _FreeBSDUnpackSource() {
         # We can't preserve hardlinks because they may have been
         # introduced by store optimization, which might break things
         # in the build.
-        freebsd-cp -pr -- "$fn" "$destination"
+        freebsd-cp -a -- "$fn" "$destination"
         chmod -R +w "$destination"
 
     else
diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 2a367753fad2..a80eedf1746d 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -74,7 +74,7 @@ in
   # passthru tests
 , pkgsi686Linux
 }: let
-self = stdenv.mkDerivation {
+self = stdenv.mkDerivation ({
   pname = "nix";
 
   version = "${version}${suffix}";
@@ -248,5 +248,9 @@ self = stdenv.mkDerivation {
     outputsToInstall = [ "out" ] ++ optional enableDocumentation "man";
     mainProgram = "nix";
   };
-};
+} // (lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
+  # FreeBSD requires linking without -z defs
+  libutil_ALLOW_UNDEFINED = 1;
+  libcmd_ALLOW_UNDEFINED = 1;
+}));
 in self
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index b42487ac956a..6a1e12d03dd5 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -243,6 +243,10 @@ in lib.makeExtensible (self: ({
   nix_2_19 = common {
     version = "2.19.2";
     hash = "sha256-iA8DqS+W2fWTfR+nNJSvMHqQ+4NpYMRT3b+2zS6JTvE=";
+    patches = lib.optionals aws-sdk-cpp.stdenv.hostPlatform.isFreeBSD [
+      ./patches/FreeBSD-tests-restricted.sh.patch
+      ./patches/FreeBSD-configure.ac.patch
+    ];
   };
 
   # The minimum Nix version supported by Nixpkgs
diff --git a/pkgs/tools/package-management/nix/patches/FreeBSD-configure.ac.patch b/pkgs/tools/package-management/nix/patches/FreeBSD-configure.ac.patch
new file mode 100644
index 000000000000..7e9dc36c381b
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/FreeBSD-configure.ac.patch
@@ -0,0 +1,14 @@
+diff --git a/configure.ac b/configure.ac
+index 6d78237f0..526114c6a 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -33,6 +33,9 @@ AC_ARG_WITH(system, AS_HELP_STRING([--with-system=SYSTEM],[Platform identifier (
+      linux-gnu*|linux-musl*)
+         # For backward compatibility, strip the `-gnu' part.
+         system="$machine_name-linux";;
++     freebsd*)
++        # freebsd does not have ABI compatibility and cannot have major version stripped
++        system="$machine_name-`echo $host_os | "$SED" -e's/\..*$//g'`";;
+      *)
+         # Strip the version number from names such as `gnu0.3',
+         # `darwin10.2.0', etc.
diff --git a/pkgs/tools/package-management/nix/patches/FreeBSD-tests-restricted.sh.patch b/pkgs/tools/package-management/nix/patches/FreeBSD-tests-restricted.sh.patch
new file mode 100644
index 000000000000..93614659487d
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/FreeBSD-tests-restricted.sh.patch
@@ -0,0 +1,11 @@
+--- source/tests/restricted.sh.bak	2023-09-12 14:19:45.950024000 +0000
++++ source/tests/restricted.sh	2023-09-12 14:20:35.139368000 +0000
+@@ -4,7 +4,7 @@
+ 
+ nix-instantiate --restrict-eval --eval -E '1 + 2'
+ (! nix-instantiate --eval --restrict-eval ./restricted.nix)
+-(! nix-instantiate --eval --restrict-eval <(echo '1 + 2'))
++TMPFILE=$(mktemp) && echo '1 + 2' >$TMPFILE && (! nix-instantiate --eval --restrict-eval $TMPFILE)
+ nix-instantiate --restrict-eval ./simple.nix -I src=.
+ nix-instantiate --restrict-eval ./simple.nix -I src1=simple.nix -I src2=config.nix -I src3=./simple.builder.sh
+ 
