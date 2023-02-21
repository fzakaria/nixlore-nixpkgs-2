From: "Etienne Laurin" <etienne@atnnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten: replace emscriptenPackages with pkgsCross.emscripten
Date: Tue, 21 Feb 2023 04:37:59 +0000
Message-ID: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
In-Reply-To: <217428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428/commits/de01f1579dee01f47d17dba8b8a5ff2f0d05805b
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emscripten.section.md                     | 198 ++++--------------
 lib/strings.nix                               |   2 +
 lib/systems/default.nix                       |   5 +-
 lib/systems/doubles.nix                       |   4 +
 lib/systems/examples.nix                      |   7 +
 lib/systems/inspect.nix                       |   3 +-
 lib/systems/parse.nix                         |   3 +-
 lib/tests/systems.nix                         |   4 +-
 .../manual/release-notes/rl-2311.section.md   |   2 +
 pkgs/build-support/cc-wrapper/default.nix     |   5 +-
 .../setup-hooks/emscripten-cmake-hook.sh      |   7 +
 .../compilers/emscripten/bintools.nix         |  68 ++++++
 .../compilers/emscripten/cache.nix            |  65 ++++++
 pkgs/development/compilers/emscripten/cc.nix  |  82 ++++++++
 .../compilers/emscripten/default.nix          |  95 ++++-----
 .../compilers/emscripten/ports.nix            | 157 ++++++++++++++
 .../compilers/ghc/common-hadrian.nix          |   9 +-
 .../em-modules/generic/default.nix            |  82 --------
 .../interpreters/python/cpython/default.nix   |   8 +-
 .../interpreters/python/passthrufun.nix       |   2 +-
 .../development/libraries/libxml2/default.nix |   2 +-
 .../development/libraries/openssl/default.nix |  10 +-
 pkgs/os-specific/linux/shadow/default.nix     |   2 +-
 pkgs/shells/bash/5.nix                        |   1 +
 pkgs/stdenv/cross/default.nix                 |  14 +-
 pkgs/stdenv/emscripten/overlay.nix            |  31 +++
 pkgs/stdenv/generic/default.nix               |   3 +-
 pkgs/top-level/all-packages.nix               |  23 +-
 pkgs/top-level/emscripten-packages.nix        | 186 ----------------
 pkgs/top-level/release-cross.nix              |  14 ++
 pkgs/top-level/splice.nix                     |   2 +-
 31 files changed, 570 insertions(+), 526 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/emscripten-cmake-hook.sh
 create mode 100644 pkgs/development/compilers/emscripten/bintools.nix
 create mode 100644 pkgs/development/compilers/emscripten/cache.nix
 create mode 100644 pkgs/development/compilers/emscripten/cc.nix
 create mode 100644 pkgs/development/compilers/emscripten/ports.nix
 delete mode 100644 pkgs/development/em-modules/generic/default.nix
 create mode 100644 pkgs/stdenv/emscripten/overlay.nix
 delete mode 100644 pkgs/top-level/emscripten-packages.nix

diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
index 5f93dd5ff315..8dc955217329 100644
--- a/doc/languages-frameworks/emscripten.section.md
+++ b/doc/languages-frameworks/emscripten.section.md
@@ -4,179 +4,51 @@
 
 This section of the manual covers how to use `emscripten` in nixpkgs.
 
-Minimal requirements:
+## Declarative usage (with `mkDerivation`) {#emscripten-declarative-usage}
 
-* nix
-* nixpkgs
+This mode makes use of `nix` for dependency management and
+cross-compilation of Emscripten libraries and targets by using
+`mkDerivation` like most other nix packages.
 
-Modes of use of `emscripten`:
+Packages built this way can use the build environment from
+`pkgsCross.emscripten.stdenv` and depend on other packages in
+`pkgsCross.emscripten`.
 
-* **Imperative usage** (on the command line):
+For example, the `hello`, `ncurses`, `gmp` and `sqlite` packages
+in `nixpkgs` build with Emscripten with no modifications.
 
-   If you want to work with `emcc`, `emconfigure` and `emmake` as you are used to from Ubuntu and similar distributions you can use these commands:
+```
+$ nix-shell '<nixpkgs>' -A pkgsCross.emscripten.hello
+$ node ./result/bin/hello
+Hello, world!
+```
 
-    * `nix-env -f "<nixpkgs>" -iA emscripten`
-    * `nix-shell -p emscripten`
+### Emscripten Ports {#emscripten-ports}
 
-* **Declarative usage**:
+In addition to nix packages that build with Emscripten, Emscripten
+itself comes with a selection of libraries that are available in
+`pkgsCross.emcsripten.emscriptenLibraries` (e.g. `harfbuzz` and
+`icu`).
 
-    This mode is far more power full since this makes use of `nix` for dependency management of emscripten libraries and targets by using the `mkDerivation` which is implemented by `pkgs.emscriptenStdenv` and `pkgs.buildEmscriptenPackage`. The source for the packages is in `pkgs/top-level/emscripten-packages.nix` and the abstraction behind it in `pkgs/development/em-modules/generic/default.nix`. From the root of the nixpkgs repository:
-    * build and install all packages:
-        * `nix-env -iA emscriptenPackages`
+## Imperative usage (on the command line) {#emscripten-imperative-usage}
 
-    * dev-shell for zlib implementation hacking:
-        * `nix-shell -A emscriptenPackages.zlib`
+It is also possible to use `emcc`, `emconfigure`, `emmake` and other
+Emscripten commands directly, as you would in Ubuntu and similar
+distributions.
 
-## Imperative usage {#imperative-usage}
+* The `emscripten` package is the default: it contains a pre-built
+  cache of Emscripten `SYSTEM` packages (such as `libc` and
+  `libembind`).
 
-A few things to note:
+* The `emscriptenFull` package additionally contains all `PORTS`
+  packages (such as `SDL2` and `sqlite`)
 
-* `export EMCC_DEBUG=2` is nice for debugging
-* `~/.emscripten`, the build artifact cache sometimes creates issues and needs to be removed from time to time
+* The `emscriptenNoCache` package contains no pre-built cache. It
+  expects that the `EM_CACHE` environment variable points to a
+  writable folder. For example:
 
-## Declarative usage {#declarative-usage}
+  ```
+  export EM_CACHE=~/.emscripten_cache
+  emcc -sUSE_SDL=2 sdl_demo.c
+  ```
 
-Let's see two different examples from `pkgs/top-level/emscripten-packages.nix`:
-
-* `pkgs.zlib.override`
-* `pkgs.buildEmscriptenPackage`
-
-Both are interesting concepts.
-
-A special requirement of the `pkgs.buildEmscriptenPackage` is the `doCheck = true` is a default meaning that each emscriptenPackage requires a `checkPhase` implemented.
-
-* Use `export EMCC_DEBUG=2` from within a emscriptenPackage's `phase` to get more detailed debug output what is going wrong.
-* ~/.emscripten cache is requiring us to set `HOME=$TMPDIR` in individual phases. This makes compilation slower but also makes it more deterministic.
-
-### Usage 1: pkgs.zlib.override {#usage-1-pkgs.zlib.override}
-
-This example uses `zlib` from nixpkgs but instead of compiling **C** to **ELF** it compiles **C** to **JS** since we were using `pkgs.zlib.override` and changed stdenv to `pkgs.emscriptenStdenv`. A few adaptions and hacks were set in place to make it working. One advantage is that when `pkgs.zlib` is updated, it will automatically update this package as well. However, this can also be the downside...
-
-See the `zlib` example:
-
-    zlib = (pkgs.zlib.override {
-      stdenv = pkgs.emscriptenStdenv;
-    }).overrideAttrs
-    (old: rec {
-      buildInputs = old.buildInputs ++ [ pkg-config ];
-      # we need to reset this setting!
-      env = (old.env or { }) // { NIX_CFLAGS_COMPILE = ""; };
-      configurePhase = ''
-        # FIXME: Some tests require writing at $HOME
-        HOME=$TMPDIR
-        runHook preConfigure
-
-        #export EMCC_DEBUG=2
-        emconfigure ./configure --prefix=$out --shared
-
-        runHook postConfigure
-      '';
-      dontStrip = true;
-      outputs = [ "out" ];
-      buildPhase = ''
-        emmake make
-      '';
-      installPhase = ''
-        emmake make install
-      '';
-      checkPhase = ''
-        echo "================= testing zlib using node ================="
-
-        echo "Compiling a custom test"
-        set -x
-        emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 test/example.c -DZ_SOLO \
-        libz.so.${old.version} -I . -o example.js
-
-        echo "Using node to execute the test"
-        ${pkgs.nodejs}/bin/node ./example.js
-
-        set +x
-        if [ $? -ne 0 ]; then
-          echo "test failed for some reason"
-          exit 1;
-        else
-          echo "it seems to work! very good."
-        fi
-        echo "================= /testing zlib using node ================="
-      '';
-
-      postPatch = pkgs.lib.optionalString pkgs.stdenv.isDarwin ''
-        substituteInPlace configure \
-          --replace '/usr/bin/libtool' 'ar' \
-          --replace 'AR="libtool"' 'AR="ar"' \
-          --replace 'ARFLAGS="-o"' 'ARFLAGS="-r"'
-      '';
-    });
-
-### Usage 2: pkgs.buildEmscriptenPackage {#usage-2-pkgs.buildemscriptenpackage}
-
-This `xmlmirror` example features a emscriptenPackage which is defined completely from this context and no `pkgs.zlib.override` is used.
-
-    xmlmirror = pkgs.buildEmscriptenPackage rec {
-      name = "xmlmirror";
-
-      buildInputs = [ pkg-config autoconf automake libtool gnumake libxml2 nodejs openjdk json_c ];
-      nativeBuildInputs = [ pkg-config zlib ];
-
-      src = pkgs.fetchgit {
-        url = "https://gitlab.com/odfplugfest/xmlmirror.git";
-        rev = "4fd7e86f7c9526b8f4c1733e5c8b45175860a8fd";
-        hash = "sha256-i+QgY+5PYVg5pwhzcDnkfXAznBg3e8sWH2jZtixuWsk=";
-      };
-
-      configurePhase = ''
-        rm -f fastXmlLint.js*
-        # a fix for ERROR:root:For asm.js, TOTAL_MEMORY must be a multiple of 16MB, was 234217728
-        # https://gitlab.com/odfplugfest/xmlmirror/issues/8
-        sed -e "s/TOTAL_MEMORY=234217728/TOTAL_MEMORY=268435456/g" -i Makefile.emEnv
-        # https://github.com/kripken/emscripten/issues/6344
-        # https://gitlab.com/odfplugfest/xmlmirror/issues/9
-        sed -e "s/\$(JSONC_LDFLAGS) \$(ZLIB_LDFLAGS) \$(LIBXML20_LDFLAGS)/\$(JSONC_LDFLAGS) \$(LIBXML20_LDFLAGS) \$(ZLIB_LDFLAGS) /g" -i Makefile.emEnv
-        # https://gitlab.com/odfplugfest/xmlmirror/issues/11
-        sed -e "s/-o fastXmlLint.js/-s EXTRA_EXPORTED_RUNTIME_METHODS='[\"ccall\", \"cwrap\"]' -o fastXmlLint.js/g" -i Makefile.emEnv
-      '';
-
-      buildPhase = ''
-        HOME=$TMPDIR
-        make -f Makefile.emEnv
-      '';
-
-      outputs = [ "out" "doc" ];
-
-      installPhase = ''
-        mkdir -p $out/share
-        mkdir -p $doc/share/${name}
-
-        cp Demo* $out/share
-        cp -R codemirror-5.12 $out/share
-        cp fastXmlLint.js* $out/share
-        cp *.xsd $out/share
-        cp *.js $out/share
-        cp *.xhtml $out/share
-        cp *.html $out/share
-        cp *.json $out/share
-        cp *.rng $out/share
-        cp README.md $doc/share/${name}
-      '';
-      checkPhase = ''
-
-      '';
-    };
-
-### Declarative debugging {#declarative-debugging}
-
-Use `nix-shell -I nixpkgs=/some/dir/nixpkgs -A emscriptenPackages.libz` and from there you can go trough the individual steps. This makes it easy to build a good `unit test` or list the files of the project.
-
-1. `nix-shell -I nixpkgs=/some/dir/nixpkgs -A emscriptenPackages.libz`
-2. `cd /tmp/`
-3. `unpackPhase`
-4. cd libz-1.2.3
-5. `configurePhase`
-6. `buildPhase`
-7. ... happy hacking...
-
-## Summary {#summary}
-
-Using this toolchain makes it easy to leverage `nix` from NixOS, MacOSX or even Windows (WSL+ubuntu+nix). This toolchain is reproducible, behaves like the rest of the packages from nixpkgs and contains a set of well working examples to learn and adapt from.
-
-If in trouble, ask the maintainers.
diff --git a/lib/strings.nix b/lib/strings.nix
index 1eb6cf9c1afb..b9285dde9cd3 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -425,6 +425,8 @@ rec {
      Example:
        escapeShellArg "esc'ape\nme"
        => "'esc'\\''ape\nme'"
+       escapeShellArg "escapeme"
+       => "'escapeme'"
   */
   escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
 
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 78ccd50ba79a..9e22aea6c14e 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -60,6 +60,7 @@ rec {
         /**/ if final.isDarwin              then "libSystem"
         else if final.isMinGW               then "msvcrt"
         else if final.isWasi                then "wasilibc"
+        else if final.isEmscripten          then "emscripten"
         else if final.isRedox               then "relibc"
         else if final.isMusl                then "musl"
         else if final.isUClibc              then "uclibc"
@@ -80,6 +81,7 @@ rec {
       # now.
       linker =
         /**/ if final.useLLVM or false      then "lld"
+        else if final.isEmscripten          then "emscripten"
         else if final.isDarwin              then "cctools"
         # "bfd" and "gold" both come from GNU binutils. The existence of Gold
         # is why we use the more obscure "bfd" and not "binutils" for this
@@ -117,6 +119,7 @@ rec {
           wasi = "Wasi";
           redox = "Redox";
           genode = "Genode";
+          emscripten = "Emscripten";
         }.${final.parsed.kernel.name} or null;
 
          # uname -m
@@ -132,7 +135,7 @@ rec {
          # uname -r
          release = null;
       };
-      isStatic = final.isWasm || final.isRedox;
+      isStatic = final.isWasm || final.isRedox || final.isEmscripten;
 
       # Just a guess, based on `system`
       inherit
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 13f029ee1f40..078930be7686 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -12,6 +12,9 @@ let
     # Darwin
     "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin"
 
+    # Emscripten
+    "wasm32-emscripten"
+
     # FreeBSD
     "i686-freebsd13" "x86_64-freebsd13"
 
@@ -109,6 +112,7 @@ in {
   openbsd       = filterDoubles predicates.isOpenBSD;
   unix          = filterDoubles predicates.isUnix;
   wasi          = filterDoubles predicates.isWasi;
+  emscripten    = filterDoubles predicates.isEmscripten;
   redox         = filterDoubles predicates.isRedox;
   windows       = filterDoubles predicates.isWindows;
   genode        = filterDoubles predicates.isGenode;
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 9ad7c3e422d8..dcfabc2af482 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -342,4 +342,11 @@ rec {
     # https://github.com/ghcjs/ghcjs/issues/53
     config = "javascript-unknown-ghcjs";
   };
+
+  # Emscripten
+  emscripten = {
+    config = "wasm32-unknown-emscripten";
+    useLLVM = true;
+    libc = null;
+  };
 }
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 022e459c3945..5d64231c5366 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -68,7 +68,7 @@ rec {
 
     isBSD          = { kernel = { families = { inherit (kernelFamilies) bsd; }; }; };
     isDarwin       = { kernel = { families = { inherit (kernelFamilies) darwin; }; }; };
-    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox ];
+    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox isEmscripten ];
 
     isMacOS        = { kernel = kernels.macos; };
     isiOS          = { kernel = kernels.ios; };
@@ -81,6 +81,7 @@ rec {
     isCygwin       = { kernel = kernels.windows; abi = abis.cygnus; };
     isMinGW        = { kernel = kernels.windows; abi = abis.gnu; };
     isWasi         = { kernel = kernels.wasi; };
+    isEmscripten   = { kernel = kernels.emscripten; };
     isRedox        = { kernel = kernels.redox; };
     isGhcjs        = { kernel = kernels.ghcjs; };
     isGenode       = { kernel = kernels.genode; };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6eb4f27cc519..110406702098 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -292,6 +292,7 @@ rec {
     openbsd  = { execFormat = elf;     families = { inherit bsd; }; };
     solaris  = { execFormat = elf;     families = { }; };
     wasi     = { execFormat = wasm;    families = { }; };
+    emscripten = { execFormat = wasm;    families = { }; };
     redox    = { execFormat = elf;     families = { }; };
     windows  = { execFormat = pe;      families = { }; };
     ghcjs    = { execFormat = unknown; families = { }; };
@@ -425,7 +426,7 @@ rec {
       }
       # cpu-vendor-os
       else if elemAt l 1 == "apple" ||
-              elem (elemAt l 2) [ "wasi" "redox" "mmixware" "ghcjs" "mingw32" ] ||
+              elem (elemAt l 2) [ "wasi" "emscripten" "redox" "mmixware" "ghcjs" "mingw32" ] ||
               hasPrefix "freebsd" (elemAt l 2) ||
               hasPrefix "netbsd" (elemAt l 2) ||
               hasPrefix "genode" (elemAt l 2)
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index e142ff307fbd..de3afb9260d8 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -36,7 +36,7 @@ lib.runTests (
 # sanity check before committing :).
 
 (with lib.systems.doubles; {
-  testall = mseteq all (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ wasi ++ windows ++ embedded ++ mmix ++ js ++ genode ++ redox);
+  testall = mseteq all (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ wasi ++ windows ++ embedded ++ mmix ++ js ++ genode ++ redox ++ emscripten);
 
   testarm = mseteq arm [ "armv5tel-linux" "armv6l-linux" "armv6l-netbsd" "armv6l-none" "armv7a-linux" "armv7a-netbsd" "armv7l-linux" "armv7l-netbsd" "arm-none" "armv7a-darwin" ];
   testarmv7 = mseteq armv7 [ "armv7a-darwin" "armv7a-linux" "armv7l-linux" "armv7a-netbsd" "armv7l-netbsd" ];
@@ -61,7 +61,7 @@ lib.runTests (
   testnetbsd = mseteq netbsd [ "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" ];
   testopenbsd = mseteq openbsd [ "i686-openbsd" "x86_64-openbsd" ];
   testwindows = mseteq windows [ "i686-cygwin" "x86_64-cygwin" "i686-windows" "x86_64-windows" ];
-  testunix = mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox);
+  testunix = mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox ++ emscripten);
 })
 
 // {
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 29ee2ec5aa61..1b29dd97f13f 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -84,6 +84,8 @@
 
 - `fontconfig` now defaults to using greyscale antialiasing instead of subpixel antialiasing because of a [recommendation from one of the downstreams](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/337). You can change this value by configuring [](#opt-fonts.fontconfig.subpixel.rgba) accordingly.
 
+- `emscriptenPackages` and `buildEmscriptenPackage` have been replaced with `pkgsCross.emscripten` and `pkgsCross.emscripten.stdenv.mkDerivation`.
+
 - The latest available version of Nextcloud is v27 (available as `pkgs.nextcloud27`). The installation logic is as follows:
   - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
   - If [`system.stateVersion`](#opt-system.stateVersion) is >=23.11, `pkgs.nextcloud27` will be installed by default.
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index db3efa068c0f..89278dc37708 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -14,7 +14,10 @@
 , propagateDoc ? cc != null && cc ? man
 , extraTools ? [], extraPackages ? [], extraBuildCommands ? ""
 , nixSupport ? {}
-, isGNU ? false, isClang ? cc.isClang or false, isCcache ? cc.isCcache or false, gnugrep ? null
+, isGNU ? false
+, isClang ? cc.isClang or false
+, isCcache ? cc.isCcache or false
+, gnugrep ? null
 , buildPackages ? {}
 , libcxx ? null
 
diff --git a/pkgs/build-support/setup-hooks/emscripten-cmake-hook.sh b/pkgs/build-support/setup-hooks/emscripten-cmake-hook.sh
new file mode 100644
index 000000000000..0b5b7ebd06d9
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/emscripten-cmake-hook.sh
@@ -0,0 +1,7 @@
+addEmscriptenCMakeEnv () {
+    cmakeFlagsArray+=(
+        "-DCMAKE_TOOLCHAIN_FILE=@emscripten@/share/emscripten/cmake/Modules/Platform/Emscripten.cmake"
+    )
+}
+
+addEnvHooks "$hostOffset" addEmscriptenCMakeEnv
diff --git a/pkgs/development/compilers/emscripten/bintools.nix b/pkgs/development/compilers/emscripten/bintools.nix
new file mode 100644
index 000000000000..18f0a71c4707
--- /dev/null
+++ b/pkgs/development/compilers/emscripten/bintools.nix
@@ -0,0 +1,68 @@
+{ emscripten
+, stdenvNoCC
+, lib
+, makeWrapper
+, wasmArch ? if stdenvNoCC.targetPlatform.isWasm
+  then stdenvNoCC.targetPlatform.uname.processor
+  else "wasm32"
+, wrapBintoolsWith
+}:
+
+let
+  stdenv = stdenvNoCC;
+  targetPrefix = "${wasmArch}-emscripten-";
+  llvm = emscripten.llvmEnv;
+
+  unwrapped = stdenv.mkDerivation {
+    pname = "${wasmArch}-emscripten-bintools";
+    version = emscripten.version;
+
+    preferLocalBuild = true;
+
+    passthru = {
+      libc_bin = null;
+      libc_dev = null;
+      libc_lib = null;
+      nativeTools = false;
+      nativeLibc = false;
+      nativePrefix = "";
+    };
+
+    dontBuild = true;
+    dontConfigure = true;
+    enableParallelBuilding = true;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      mkdir -p $out/nix-support
+
+      makeWrapper ${emscripten}/bin/emar $out/bin/ar
+      makeWrapper ${emscripten}/bin/emranlib $out/bin/ranlib
+      makeWrapper ${emscripten}/bin/emsize $out/bin/size
+
+      lnLLVM () { ln -s ${llvm}/bin/$1 $out/bin/$2; }
+      lnLLVM llvm-objdump objdump
+      lnLLVM llvm-objcopy objcopy
+      lnLLVM llvm-strings strings
+      lnLLVM llvm-as as
+      lnLLVM llvm-nm nm
+      lnLLVM llvm-cxxfilt c++filt
+      lnLLVM llvm-addr2line addr2line
+
+      runHook postInstall
+    '';
+
+    meta = emscripten.meta // (with lib; {
+      description = "Lightweight Emscripten wrapper that can be bintools-wrapped";
+      maintainers = with maintainers; [ atnnn ];
+    });
+  };
+
+in
+wrapBintoolsWith { bintools = unwrapped; }
diff --git a/pkgs/development/compilers/emscripten/cache.nix b/pkgs/development/compilers/emscripten/cache.nix
new file mode 100644
index 000000000000..174cfa23eabf
--- /dev/null
+++ b/pkgs/development/compilers/emscripten/cache.nix
@@ -0,0 +1,65 @@
+{ emscriptenNoCache
+, stdenvNoCC
+, lndir
+, lib
+, emscriptenInheritCaches ? [ ]
+, emscriptenCachePackages ? [ "SYSTEM" ]
+, embuilderFlags ? [ ]
+}:
+let
+
+  names = lib.concatStringsSep "-" emscriptenCachePackages;
+
+  cache = stdenvNoCC.mkDerivation {
+    pname = "emscripten-cache-${names}";
+    version = emscriptenNoCache.version;
+
+    passthru = {
+      inherit asLibrary;
+    };
+
+    dontUnpack = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export EM_CACHE=$out/share/emscripten/cache
+      mkdir -p $EM_CACHE
+
+    '' + lib.concatStrings (map
+      (base: ''
+        cp --recursive ${base}/share/emscripten/cache/. $EM_CACHE
+        chmod --recursive u+w $EM_CACHE
+      '')
+      emscriptenInheritCaches) + ''
+      rm -f $EM_CACHE/cache.lock
+    '' + lib.optionalString (emscriptenCachePackages != [ ]) ''
+      ${emscriptenNoCache}/bin/embuilder.py build \
+        ${lib.concatStringsSep " " embuilderFlags} \
+        ${lib.concatStringsSep " " emscriptenCachePackages}
+    '' + ''
+      runHook postBuild;
+    '';
+  };
+
+  asLibrary = emscriptenStdenv:
+    assert emscriptenStdenv.hostPlatform.isEmscripten;
+    emscriptenStdenv.mkDerivation {
+      pname = if names == "" then "unknown" else names;
+      version = "emscripten-${emscriptenNoCache.version}";
+      passthru = {
+        emscriptenCache = cache;
+      };
+      dontUnpack = true;
+      dontBuild = true;
+      installPhase = ''
+        runHook preInstall
+        find ${cache}/share/emscripten/cache/sysroot -type f | while read -r path; do
+           install -D "$path" "$out/''${path#${cache}/share/emscripten/cache/sysroot/}"
+        done
+        runHook postInstall
+      '';
+    };
+
+in
+cache
diff --git a/pkgs/development/compilers/emscripten/cc.nix b/pkgs/development/compilers/emscripten/cc.nix
new file mode 100644
index 000000000000..e414ef65ce60
--- /dev/null
+++ b/pkgs/development/compilers/emscripten/cc.nix
@@ -0,0 +1,82 @@
+{ emscripten
+, python3
+, nodejs
+, gnumake
+, coreutils
+, pkg-config
+, stdenvNoCC
+, lib
+, writeScript
+, makeWrapper
+, runtimeShell
+, wrapCCWith
+, writeText
+, makeSetupHook
+}:
+
+let
+  stdenv = stdenvNoCC;
+  targetPrefix = "${wasmArch}-unknown-emscripten-";
+  wasmArch = stdenvNoCC.targetPlatform.uname.processor;
+
+  unwrapped = stdenv.mkDerivation {
+    pname = "${wasmArch}-emscripten-cc";
+    version = emscripten.version;
+
+    preferLocalBuild = true;
+
+    dontBuild = true;
+    dontConfigure = true;
+    enableParallelBuilding = true;
+
+    nativeBuildInputs = [ makeWrapper emscripten ];
+
+    propagatedBuildInputs = [ python3 ];
+
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+
+      args=(
+        --add-flags -Wno-limited-postlink-optimizations
+        --add-flags -sSINGLE_FILE
+      )
+      makeWrapper ${emscripten}/bin/emcc $out/bin/${targetPrefix}cc "${"$"}{args[@]}"
+      makeWrapper ${emscripten}/bin/em++ $out/bin/${targetPrefix}c++ "${"$"}{args[@]}"
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      isGNU = false;
+      isClang = true;
+      isEmscripten = true;
+      inherit targetPrefix nodejs emscripten;
+    };
+
+    meta = emscripten.meta // (with lib; {
+      description = "Lightweight Emscripten wrapper that can be cc-wrapped";
+      maintainers = with maintainers; [ atnnn ];
+      platforms = lib.subtractLists platforms.emscripten platforms.all;
+    });
+  };
+
+  setupHook = makeSetupHook
+    {
+      name = "emscripten-cc-setup-hook";
+    }
+    (writeText "emscriptenCCSetupHook.sh" ''
+      addEmscriptenCCEnv () {
+        export LD=false
+      }
+      addEnvHooks "$hostOffset" addEmscriptenCCEnv
+    '');
+
+in
+wrapCCWith {
+  cc = unwrapped;
+  extraTools = [ setupHook ];
+}
diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index be7461582303..7064a73cf52e 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, python3, nodejs, closurecompiler
+{ lib, stdenv, fetchFromGitHub, python3, nodejs, closurecompiler, python3Packages
 , jre, binaryen
 , llvmPackages
 , symlinkJoin, makeWrapper, substituteAll
 , buildNpmPackage
-, emscripten
-}:
+, emscriptenCache
+}: let
 
-stdenv.mkDerivation rec {
+executables = "em++ em-config emar emcc emcmake emconfigure emmake emranlib emrun emscons emsize";
+
+in stdenv.mkDerivation rec {
   pname = "emscripten";
   version = "3.1.42";
 
@@ -38,6 +40,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ nodejs python3 ];
+  depsBuildBuild = [ closurecompiler jre ];
 
   patches = [
     (substituteAll {
@@ -51,32 +54,35 @@ stdenv.mkDerivation rec {
 
     patchShebangs .
 
-    # fixes cmake support
-    sed -i -e "s/print \('emcc (Emscript.*\)/sys.stderr.write(\1); sys.stderr.flush()/g" emcc.py
-
-    # disables cache in user home, use installation directory instead
-    sed -i '/^def/!s/root_is_writable()/True/' tools/config.py
-    sed -i "/^def check_sanity/a\\  return" tools/shared.py
-
-    echo "EMSCRIPTEN_ROOT = '$out/share/emscripten'" > .emscripten
-    echo "LLVM_ROOT = '${llvmEnv}/bin'" >> .emscripten
+    echo "LLVM_ROOT = '${llvmEnv}/bin'" > .emscripten
     echo "NODE_JS = '${nodejs}/bin/node'" >> .emscripten
     echo "JS_ENGINES = [NODE_JS]" >> .emscripten
-    echo "CLOSURE_COMPILER = ['${closurecompiler}/bin/closure-compiler']" >> .emscripten
-    echo "JAVA = '${jre}/bin/java'" >> .emscripten
-    # to make the test(s) below work
-    # echo "SPIDERMONKEY_ENGINE = []" >> .emscripten
+    echo "CLOSURE_COMPILER = ['$closurecompiler/bin/closure-compiler']" >> .emscripten
+    echo "JAVA = '$jre/bin/java'" >> .emscripten
     echo "BINARYEN_ROOT = '${binaryen}'" >> .emscripten
 
-    # make emconfigure/emcmake use the correct (wrapped) binaries
-    sed -i "s|^EMCC =.*|EMCC='$out/bin/emcc'|" tools/shared.py
-    sed -i "s|^EMXX =.*|EMXX='$out/bin/em++'|" tools/shared.py
-    sed -i "s|^EMAR =.*|EMAR='$out/bin/emar'|" tools/shared.py
-    sed -i "s|^EMRANLIB =.*|EMRANLIB='$out/bin/emranlib'|" tools/shared.py
+    for b in ${executables}; do
+       sed -i $b -e"1a\
+       export NODE_PATH=${nodeModules};\
+       export PYTHON=${python3}/bin/python;\
+       export PYTHONPATH='${python3Packages.makePythonPath [ python3Packages.requests ]}';\
+  '' + lib.optionalString (emscriptenCache != null) ''
+       export EM_CACHE=${emscriptenCache}/share/emscripten/cache;\
+       export EM_FROZEN_CACHE=1;\
+  '' + ''
+      "
+    done
 
     runHook postBuild
   '';
 
+  doCheck = emscriptenCache != null;
+  checkPhase = ''
+    runHook preCheck
+    python test/runner.py test_hello_world
+    runHook postCheck
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -85,52 +91,25 @@ stdenv.mkDerivation rec {
     cp -r . $appdir
     chmod -R +w $appdir
 
-    mkdir -p $out/bin
-    for b in em++ em-config emar embuilder.py emcc emcmake emconfigure emmake emranlib emrun emscons emsize; do
-      makeWrapper $appdir/$b $out/bin/$b \
-        --set NODE_PATH ${nodeModules} \
-        --set EM_EXCLUSIVE_CACHE_ACCESS 1 \
-        --set PYTHON ${python3}/bin/python
-    done
+    echo "EMSCRIPTEN_ROOT = '$appdir'" >> $appdir/.emscripten
 
-    # precompile libc (etc.) in all variants:
-    pushd $TMPDIR
-    echo 'int __main_argc_argv( int a, int b ) { return 42; }' >test.c
-    for LTO in -flto ""; do
-      for BIND in "" "--bind"; do
-        # starting with emscripten 3.1.32+,
-        # if pthreads and relocatable are both used,
-        # _emscripten_thread_exit_joinable must be exported
-        # (see https://github.com/emscripten-core/emscripten/pull/18376)
-        # TODO: get library cache to build with both enabled and function exported
-        $out/bin/emcc $LTO $BIND test.c
-        $out/bin/emcc $LTO $BIND -s RELOCATABLE test.c
-        $out/bin/emcc $LTO $BIND -s USE_PTHREADS test.c
-      done
+    mkdir -p $out/bin
+    for b in ${executables}; do
+      makeWrapper $appdir/$b $out/bin/$b
     done
-    popd
-
-    export PYTHON=${python3}/bin/python
-    export NODE_PATH=${nodeModules}
-    pushd $appdir
-    python test/runner.py test_hello_world
-    popd
+    makeWrapper $appdir/embuilder.py $out/bin/embuilder.py \
+      --set NODE_PATH ${nodeModules} \
+      --set PYTHON ${python3}/bin/python \
+      --set PYTHONPATH '${python3Packages.makePythonPath [ python3Packages.requests ]}'
 
     runHook postInstall
   '';
 
-  passthru = {
-    # HACK: Make emscripten look more like a cc-wrapper to GHC
-    # when building the javascript backend.
-    targetPrefix = "em";
-    bintools = emscripten;
-  };
-
   meta = with lib; {
     homepage = "https://github.com/emscripten-core/emscripten";
     description = "An LLVM-to-JavaScript Compiler";
     platforms = platforms.all;
-    maintainers = with maintainers; [ qknight matthewbauer raitobezarius ];
+    maintainers = with maintainers; [ qknight matthewbauer raitobezarius atnnn ];
     license = licenses.ncsa;
   };
 }
diff --git a/pkgs/development/compilers/emscripten/ports.nix b/pkgs/development/compilers/emscripten/ports.nix
new file mode 100644
index 000000000000..52d2c1e1c8bc
--- /dev/null
+++ b/pkgs/development/compilers/emscripten/ports.nix
@@ -0,0 +1,157 @@
+{ stdenv
+, fetchzip
+, coreutils
+, emscriptenCache
+}:
+
+let
+
+  mkEmscriptenPortsDerivation = { name, url, sha256, depends ? [ ], extraSuffixes ? [ ] }:
+    let
+
+      extension = builtins.elemAt (builtins.match ".*\\.([^.]+)" url) 0;
+
+      sourceCache = derivation {
+        system = builtins.currentSystem;
+        name = "${name}-emscripten-port-source-cache";
+        builder = stdenv.shell;
+        source = fetchzip {
+          inherit url sha256;
+          stripRoot = false;
+        };
+        args = [
+          "-c"
+          ''
+            ${coreutils}/bin/mkdir -p $out/share/emscripten/cache/ports/${name}
+            ${coreutils}/bin/cp --recursive $source/. $out/share/emscripten/cache/ports/${name}
+            ${coreutils}/bin/touch $out/share/emscripten/cache/ports/${name}.${extension}
+            echo '${url}' > $out/share/emscripten/cache/ports/${name}/.emscripten_url
+          ''
+        ];
+      };
+    in
+    emscriptenCache.override {
+      emscriptenInheritCaches = [ emscriptenCache sourceCache ] ++ depends;
+      emscriptenCachePackages = [ name ] ++ map (extra: "${name}${extra}") extraSuffixes;
+    };
+
+  portsSpecs = {
+    # URL, suffixes, extras and depends must match those that embuilder.py expects
+    sdl2 = {
+      url = "https://github.com/libsdl-org/SDL/archive/release-2.24.2.zip";
+      sha256 = "sha256-foIyqJyUYya4oHkPrtGdnoMcOv16HolYExmiQOPBvBk=";
+      extraSuffixes = [ "-mt" ];
+    };
+    boost_headers = {
+      url = "https://github.com/emscripten-ports/boost/releases/download/boost-1.75.0/boost-headers-1.75.0.zip";
+      sha256 = "sha256-ezwSMlIzchKAcxy+ixFxP0clEWngaT5waMSSp082z84=";
+    };
+    sdl2_gfx = {
+      url = "https://github.com/svn2github/sdl2_gfx/archive/2b147ffef10ec541d3eace326eafe11a54e635f8.zip";
+      sha256 = "sha256-Lh/wLgUzkTJ+a5DHgQc/JmGNL5QmvwvnoLLC1JZOR84=";
+      depends = [ ports.sdl2 ];
+    };
+    sdl2_image = {
+      url = "https://github.com/libsdl-org/SDL_image/archive/refs/tags/release-2.6.0.zip";
+      sha256 = "sha256-u1MXDxu6ZTcuQfmK+GhMsRopnORjdHN6hLoW+KHQjVo=";
+      depends = [ ports.sdl2 ];
+    };
+    sdl2_mixer = {
+      url = "https://github.com/libsdl-org/SDL_mixer/archive/release-2.0.4.zip";
+      sha256 = "sha256-BQ3yaxB1V/rATjWSaEuHc3ZAi1iyNG2b2ed9SeIDNQQ=";
+      depends = [ ports.vorbis ports.sdl2 ];
+    };
+    sdl2_net = {
+      url = "https://github.com/emscripten-ports/SDL2_net/archive/version_2.zip";
+      sha256 = "sha256-NWXgVSIvHIoE5YQUnSAcVvuutKhxa0AuPZhodvb4k3k=";
+      depends = [ ports.sdl2 ];
+    };
+    sdl2_ttf = {
+      url = "https://github.com/libsdl-org/SDL_ttf/archive/release-2.20.2.zip";
+      sha256 = "sha256-JUzOjGeQMR2mPCNZ0tZh/87401kBoCMi0mWjofdMxjc=";
+      depends = [ ports.sdl2 ports.harfbuzz ];
+    };
+    bullet = {
+      url = "https://github.com/emscripten-ports/bullet/archive/version_1.zip";
+      sha256 = "sha256-pcmCUE++CXY+xegV8prSrWq79iwDnKmVEhWHIVaeH7Q=";
+    };
+    bzip2 = {
+      url = "https://github.com/emscripten-ports/bzip2/archive/1.0.6.zip";
+      sha256 = "sha256-LKYisuMW9OGMJX04epqTYQ9RkUdLTRXZ7nGF1J8V7oY=";
+    };
+    cocos2d = {
+      url = "https://github.com/emscripten-ports/Cocos2d/archive/version_3_3.zip";
+      sha256 = "sha256-AoN+NT170jy/Iw+LLdVHQdwRQ1/rIE26fUj10wxUu0g=";
+      depends = [ ports.libpng ];
+    };
+    harfbuzz = {
+      url = "https://github.com/harfbuzz/harfbuzz/releases/download/3.2.0/harfbuzz-3.2.0.tar.xz";
+      sha256 = "sha256-OJ9dKDcwnqDsHlc1mzyuWY8UMvZSCrrRMJ/5gOAczjA=";
+      extraSuffixes = [ "-mt" ];
+      depends = [ ports.freetype ];
+    };
+    freetype = {
+      url = "https://github.com/emscripten-ports/FreeType/archive/version_1.zip";
+      sha256 = "sha256-mawoDIWaYHHw+8bFgAhSQkx5DEooVxW1yZhGcxyygQM=";
+    };
+    icu = {
+      url = "https://github.com/unicode-org/icu/releases/download/release-68-2/icu4c-68_2-src.zip";
+      sha256 = "sha256-4SDmJ4ISORm6K31OTtD9ik8QQuOte9i2jYaWjluQWnI=";
+      extraSuffixes = [ "-mt" ];
+    };
+    libjpeg = {
+      url = "https://storage.googleapis.com/webassembly/emscripten-ports/jpegsrc.v9c.tar.gz";
+      sha256 = "sha256-SZ0g9UsM8VcXu2DfF/k9FUa6V7W2f5GPGQk4buWdU4s=";
+    };
+    libmodplug = {
+      url = "https://github.com/jancc/libmodplug/archive/v11022021.zip";
+      sha256 = "sha256-hzXN30IocklLty8daZSF5rHQJ4xHKLWzCQP7o0m5Z0s=";
+    };
+    libpng = {
+      url = "https://storage.googleapis.com/webassembly/emscripten-ports/libpng-1.6.39.tar.gz";
+      sha256 = "sha256-Msu/iLhWkOo1ZEfIg2PooArweEKPG4HbfyoO56yMTwA=";
+      extraSuffixes = [ "-mt" ];
+      depends = [ ports.zlib ];
+    };
+    mpg123 = {
+      url = "https://www.mpg123.de/download/mpg123-1.26.2.tar.bz2";
+      sha256 = "sha256-UlxJZOgx1Q2mg03ZnnOmqcw8bda9DkrzBALfWYipp/0=";
+    };
+    ogg = {
+      url = "https://github.com/emscripten-ports/ogg/archive/version_1.zip";
+      sha256 = "sha256-sY23SWO9bvyEac/tFRW/8D7aL3HQH09kBJ89hEvdShE=";
+    };
+    regal = {
+      url = "https://github.com/emscripten-ports/regal/archive/version_7.zip";
+      sha256 = "sha256-r4S9TTmyWqA3pNpEUKuHy5jCV8kSj21UTSuiNNhZhgQ=";
+      extraSuffixes = [ "-mt" ];
+    };
+    sqlite3 = {
+      url = "https://www.sqlite.org/2022/sqlite-amalgamation-3390000.zip";
+      sha256 = "sha256-TVvLrcy+P1SpIueHN3ZT8HOqjUtk8wpLmOQJWsusdIM=";
+      extraSuffixes = [ "-mt" ];
+    };
+    vorbis = {
+      url = "https://github.com/emscripten-ports/vorbis/archive/version_1.zip";
+      sha256 = "sha256-b4TqCb0ADTs70gecNm70ErbgbZzoNdVhBLTAnuY2gxk=";
+      depends = [ ports.ogg ];
+    };
+    zlib = {
+      url = "https://github.com/madler/zlib/archive/refs/tags/v1.2.13.tar.gz";
+      sha256 = "sha256-3PRZTg9Vtg3HMxACsiOTOQkrBsZUEy+setq286woflY=";
+    };
+  };
+
+  ports = builtins.mapAttrs
+    (name: args:
+      mkEmscriptenPortsDerivation ({ inherit name; } // args))
+    portsSpecs;
+
+in
+ports // {
+  inherit mkEmscriptenPortsDerivation;
+  all = emscriptenCache.override {
+    emscriptenInheritCaches = [ emscriptenCache ] ++ builtins.attrValues ports;
+    emscriptenCachePackages = [ ];
+  };
+}
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index b90a4934fdba..5348a6356b41 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -209,7 +209,7 @@ let
   # GHC doesn't seem to have {LLC,OPT}_HOST
   toolsForTarget = [
     (if targetPlatform.isGhcjs
-     then pkgsBuildTarget.emscripten
+     then pkgsBuildTarget.emscriptenCC
      else pkgsBuildTarget.targetPackages.stdenv.cc)
   ] ++ lib.optional useLLVM buildTargetLlvmPackages.llvm;
 
@@ -333,13 +333,6 @@ stdenv.mkDerivation ({
                     '*-android*|*-gnueabi*|*-musleabi*)'
       done
   ''
-  # Need to make writable EM_CACHE for emscripten
-  # https://gitlab.haskell.org/ghc/ghc/-/wikis/javascript-backend#configure-fails-with-sub-word-sized-atomic-operations-not-available
-  + lib.optionalString targetPlatform.isGhcjs ''
-    export EM_CACHE="$(mktemp -d emcache.XXXXXXXXXX)"
-    cp -Lr ${targetCC /* == emscripten */}/share/emscripten/cache/* "$EM_CACHE/"
-    chmod u+rwX -R "$EM_CACHE"
-  ''
   # Create bash array hadrianFlagsArray for use in buildPhase. Do it in
   # preConfigure, so overrideAttrs can be used to modify it effectively.
   # hadrianSettings are passed via the command line so they are more visible
diff --git a/pkgs/development/em-modules/generic/default.nix b/pkgs/development/em-modules/generic/default.nix
deleted file mode 100644
index eac0fcde53f6..000000000000
--- a/pkgs/development/em-modules/generic/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ pkgs, lib, emscripten, python3 }:
-
-argsFun:
-
-let
-  wrapDerivation = f:
-    pkgs.stdenv.mkDerivation (finalAttrs:
-      f (lib.toFunction argsFun finalAttrs)
-    );
-in
-wrapDerivation (
-{ buildInputs ? [], nativeBuildInputs ? []
-
-, enableParallelBuilding ? true
-
-, meta ? {}, ... } @ args:
-
-  args //
-  {
-
-  pname = "emscripten-${lib.getName args}";
-  version = lib.getVersion args;
-  buildInputs = [ emscripten python3 ] ++ buildInputs;
-  nativeBuildInputs = [ emscripten python3 ] ++ nativeBuildInputs;
-
-  # fake conftest results with emscripten's python magic
-  EMCONFIGURE_JS=2;
-
-  # removes archive indices
-  dontStrip = args.dontStrip or true;
-
-  configurePhase = args.configurePhase or ''
-    # FIXME: Some tests require writing at $HOME
-    HOME=$TMPDIR
-    runHook preConfigure
-
-    emconfigure ./configure --prefix=$out
-
-    mkdir -p .emscriptencache
-    export EM_CACHE=$(pwd)/.emscriptencache
-
-    runHook postConfigure
-  '';
-
-  buildPhase = args.buildPhase or ''
-    runHook preBuild
-
-    HOME=$TMPDIR
-
-    emmake make
-
-    runHook postBuild
-  '';
-
-  doCheck = true;
-
-  checkPhase = args.checkPhase or ''
-    runHook preCheck
-
-    echo "Please provide a test for your emscripten based library/tool, see libxml2 as an exmple on how to use emcc/node to verify your build"
-    echo ""
-    echo "In normal C 'unresolved symbols' would yield an error and a breake of execution. In contrast, in emscripten they are only a warning which is ok given that emscripten assumptions about shared libraries."
-    echo "  -> https://github.com/kripken/emscripten/wiki/Linking"
-    echo "So just assume the dependencies were built using hydra, then YOU WILL NEVER see the warning and your code depending on a library will always fail!"
-    exit 1
-
-    runHook postCheck
-  '';
-
-  enableParallelBuilding = args.enableParallelBuilding or true;
-
-  meta = {
-    # Add default meta information
-    platforms = lib.platforms.all;
-    # Do not build this automatically
-    hydraPlatforms = [];
-  } // meta // {
-    # add an extra maintainer to every package
-    maintainers = (meta.maintainers or []) ++
-                  [ lib.maintainers.qknight ];
-  };
-})
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index ff103373a10f..4f8b47a3ff62 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -108,8 +108,12 @@ let
     pythonOnBuildForBuild = override pkgsBuildBuild.${pythonAttr};
     pythonOnBuildForHost = override pkgsBuildHost.${pythonAttr};
     pythonOnBuildForTarget = override pkgsBuildTarget.${pythonAttr};
-    pythonOnHostForHost = override pkgsHostHost.${pythonAttr};
-    pythonOnTargetForTarget = lib.optionalAttrs (lib.hasAttr pythonAttr pkgsTargetTarget) (override pkgsTargetTarget.${pythonAttr});
+    pythonOnHostForHost =
+      if stdenv.hostPlatform.isEmscripten then {} else
+      override pkgsHostHost.${pythonAttr};
+    pythonOnTargetForTarget =
+      if stdenv.hostPlatform.isEmscripten then {} else
+      lib.optionalAttrs (lib.hasAttr pythonAttr pkgsTargetTarget) (override pkgsTargetTarget.${pythonAttr});
   };
 
   version = with sourceVersion; "${major}.${minor}.${patch}${suffix}";
diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index aa63f354e085..5decdc654e37 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -43,7 +43,7 @@
         selfBuildBuild = pythonOnBuildForBuild.pkgs;
         selfBuildHost = pythonOnBuildForHost.pkgs;
         selfBuildTarget = pythonOnBuildForTarget.pkgs;
-        selfHostHost = pythonOnHostForHost.pkgs;
+        selfHostHost = pythonOnHostForHost.pkgs or {};
         selfTargetTarget = pythonOnTargetForTarget.pkgs or {}; # There is no Python TargetTarget.
       };
       hooks = import ./hooks/default.nix;
diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index a5eafa0fdecb..9f537e8dc51f 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -27,7 +27,7 @@ let
   # https://gitlab.gnome.org/GNOME/libxml2/-/commit/b706824b612adb2c8255819c9a55e78b52774a3c
   # This case is encountered "temporarily" during stdenv bootstrapping on darwin.
   # Beware that the old version has known security issues, so the final set shouldn't use it.
-  oldVer = python.pname == "python3-minimal";
+  oldVer = pythonSupport && python.pname == "python3-minimal";
 in
   assert oldVer -> stdenv.isDarwin; # reduce likelihood of using old libxml2 unintentionally
 
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 548b5ee1f2c6..497e385bbde5 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, buildPackages, perl, coreutils, writeShellScript
+{ lib, stdenv, fetchurl, buildPackages, perl, coreutils
 , makeWrapper
 , withCryptodev ? false, cryptodev
 , withZlib ? false, zlib
@@ -18,6 +18,8 @@
 # files.
 
 let
+  useMakeWrapper = !stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isEmscripten;
+
   common = { version, sha256, patches ? [], withDocs ? false, extraMeta ? {} }:
    stdenv.mkDerivation (finalAttrs: {
     pname = "openssl";
@@ -70,7 +72,7 @@ let
       stdenv.cc.isGNU;
 
     nativeBuildInputs =
-         lib.optional (!stdenv.hostPlatform.isWindows) makeWrapper
+         lib.optional useMakeWrapper makeWrapper
       ++ [ perl ]
       ++ lib.optionals static [ removeReferencesTo ];
     buildInputs = lib.optional withCryptodev cryptodev
@@ -107,6 +109,8 @@ let
           else "./Configure linux-generic${toString stdenv.hostPlatform.parsed.cpu.bits}"
         else if stdenv.hostPlatform.isiOS
           then "./Configure ios${toString stdenv.hostPlatform.parsed.cpu.bits}-cross"
+        else if stdenv.hostPlatform.isEmscripten
+          then "./Configure no-engine no-dso no-dgram no-sock no-srtp no-stdio no-err no-ocsp no-psk no-ts no-asm"
         else
           throw "Not sure what configuration to use for ${stdenv.hostPlatform.config}"
       );
@@ -172,7 +176,7 @@ let
       mkdir -p $bin
       mv $out/bin $bin/bin
 
-    '' + lib.optionalString (!stdenv.hostPlatform.isWindows)
+    '' + lib.optionalString useMakeWrapper
       # makeWrapper is broken for windows cross (https://github.com/NixOS/nixpkgs/issues/120726)
     ''
       # c_rehash is a legacy perl script with the same functionality
diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
index f0e2c281aa56..32daf145d68f 100644
--- a/pkgs/os-specific/linux/shadow/default.nix
+++ b/pkgs/os-specific/linux/shadow/default.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  disallowedReferences = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) stdenv.shellPackage;
+  disallowedReferences = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform && stdenv ? shellPackage) stdenv.shellPackage;
 
   meta = with lib; {
     homepage = "https://github.com/shadow-maint";
diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 00b4a707ed08..a19941833b1a 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -136,6 +136,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl3Plus;
     platforms = platforms.all;
+    badPlatforms = lib.platforms.emscripten ++ lib.platforms.windows;
     maintainers = with maintainers; [ dtzWill ];
     mainProgram = "bash";
   };
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index cf6a55fec208..de4330bbdb78 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -42,7 +42,12 @@ in lib.init bootStages ++ [
       else lib.id;
   in {
     inherit config;
-    overlays = overlays ++ crossOverlays;
+    overlays =
+      lib.optionals crossSystem.isEmscripten [
+        (import ../emscripten/overlay.nix)
+      ]
+      ++ overlays
+      ++ crossOverlays;
     selfBuild = false;
     stdenv = adaptStdenv (buildPackages.stdenv.override (old: rec {
       buildPlatform = localSystem;
@@ -69,6 +74,8 @@ in lib.init bootStages ++ [
              # `tryEval` wouldn't catch, wrecking accessing previous stages
              # when there is a C compiler and everything should be fine.
              then throw "no C compiler provided for this platform"
+           else if crossSystem.isEmscripten
+             then buildPackages.emscriptenCC
            else if crossSystem.isDarwin
              then buildPackages.llvmPackages.libcxxClang
            else if crossSystem.useLLVM or false
@@ -83,8 +90,9 @@ in lib.init bootStages ++ [
              (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode;
                in f hostPlatform && !(f buildPlatform) )
              buildPackages.updateAutotoolsGnuConfigScriptsHook
-        ;
+        ++ lib.optional (hostPlatform.isEmscripten)
+          buildPackages.emscriptenCMakeSetupHook
+      ;
     }));
   })
-
 ]
diff --git a/pkgs/stdenv/emscripten/overlay.nix b/pkgs/stdenv/emscripten/overlay.nix
new file mode 100644
index 000000000000..0a92d52b70ab
--- /dev/null
+++ b/pkgs/stdenv/emscripten/overlay.nix
@@ -0,0 +1,31 @@
+self: super:
+{
+  pkg-config = super.pkg-config.overrideAttrs (_: attrs: {
+    setupHooks = attrs.setupHooks ++ [
+      (self.writeTextFile "emscripten-pkg-config-hook" ''
+        export PKG_CONFIG_LIBDIR=${self.emscripten}/share/emscripten/cache/sysroot/lib/pkgconfig
+      '')
+    ];
+  });
+
+  emscriptenLibraries = super.recurseIntoAttrs (super.lib.mapAttrs'
+    (name: port: {
+      inherit name;
+      value = port.asLibrary super.stdenv;
+    })
+    (with super.buildPackages.emscriptenPorts; {
+      inherit bullet bzip2 giflib harfbuzz icu libjpeg libmodplug libpng mpg123 zlib;
+      SDL2 = sdl2;
+      SDL2_gfx = sdl2_gfx;
+      SDL2_image = sdl2_image;
+      SDL2_mixer = sdl2_mixer;
+      SDL2_net = sdl2_net;
+      SDL2_ttf = sdl2_ttf;
+      libogg = ogg;
+      sqlite = sqlite3;
+      libvorbis = vorbis;
+    }));
+
+  # Override some packages that don't work with their emscripten port
+  inherit (self.emscriptenLibraries) icu;
+}
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index cf194be92bd7..63c34f9e27db 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -148,7 +148,8 @@ let
         isDarwin isLinux isSunOS isCygwin isBSD isFreeBSD isOpenBSD
         isi686 isx86_32 isx86_64
         is32bit is64bit
-        isAarch32 isAarch64 isMips isBigEndian;
+        isAarch32 isAarch64 isMips isBigEndian
+        isEmscripten;
 
       # Override `system` so that packages can get the system of the host
       # platform through `stdenv.system`. `system` is originally set to the
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc3904692e41..77727c46b242 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7478,10 +7478,6 @@ with pkgs;
 
   zzuf = callPackage ../tools/security/zzuf { };
 
-  ### DEVELOPMENT / EMSCRIPTEN
-
-  buildEmscriptenPackage = callPackage ../development/em-modules/generic { };
-
   carp = callPackage ../development/compilers/carp { };
 
   cholmod-extra = callPackage ../development/libraries/science/math/cholmod-extra { };
@@ -7495,10 +7491,16 @@ with pkgs;
   emscripten = callPackage ../development/compilers/emscripten {
     llvmPackages = llvmPackages_16;
   };
-
-  emscriptenPackages = recurseIntoAttrs (callPackage ./emscripten-packages.nix { });
-
-  emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
+  emscriptenCache = callPackage ../development/compilers/emscripten/cache.nix { };
+  emscriptenNoCache = emscripten.override { emscriptenCache = null; };
+  emscriptenPorts = callPackage ../development/compilers/emscripten/ports.nix {};
+  emscriptenFull = emscripten.override { emscriptenCache = emscriptenPorts.all; };
+  emscriptenCC = callPackage ../development/compilers/emscripten/cc.nix {};
+  emscriptenBintools = callPackage ../development/compilers/emscripten/bintools.nix {};
+  emscriptenCMakeSetupHook = makeSetupHook {
+    name = "emscripten-cmake-hook";
+    substitutions = { inherit emscripten; };
+  } ../build-support/setup-hooks/emscripten-cmake-hook.sh;
 
   efibootmgr = callPackage ../tools/system/efibootmgr { };
 
@@ -18311,8 +18313,9 @@ with pkgs;
   # In other words, try to only use this in wrappers, and only use those
   # wrappers from the next stage.
   bintools-unwrapped = let
-    inherit (stdenv.targetPlatform) linker;
-  in     if linker == "lld"     then llvmPackages.bintools-unwrapped
+    inherit (stdenv.targetPlatform) linker isEmscripten;
+  in     if isEmscripten        then emscriptenBintools.bintools
+    else if linker == "lld"     then llvmPackages.bintools-unwrapped
     else if linker == "cctools" then darwin.binutils-unwrapped
     else if linker == "bfd"     then binutils-unwrapped
     else if linker == "gold"    then binutils-unwrapped
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
deleted file mode 100644
index f4d2fd06a90c..000000000000
--- a/pkgs/top-level/emscripten-packages.nix
+++ /dev/null
@@ -1,186 +0,0 @@
-{ pkgs }:
-
-with pkgs;
-
-# emscripten toolchain abstraction for nix
-# https://github.com/NixOS/nixpkgs/pull/16208
-
-rec {
-  json_c = (pkgs.json_c.override {
-    stdenv = pkgs.emscriptenStdenv;
-  }).overrideAttrs
-    (old: {
-      nativeBuildInputs = [ pkg-config cmake ];
-      propagatedBuildInputs = [ zlib ];
-      configurePhase = ''
-        HOME=$TMPDIR
-        mkdir -p .emscriptencache
-        export EM_CACHE=$(pwd)/.emscriptencache
-        emcmake cmake . $cmakeFlags -DCMAKE_INSTALL_PREFIX=$out -DCMAKE_INSTALL_INCLUDEDIR=$dev/include
-      '';
-      checkPhase = ''
-        echo "================= testing json_c using node ================="
-
-        echo "Compiling a custom test"
-        set -x
-        emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 tests/test1.c \
-          `pkg-config zlib --cflags` \
-          `pkg-config zlib --libs` \
-          -I . \
-          libjson-c.a \
-          -o ./test1.js
-
-        echo "Using node to execute the test which basically outputs an error on stderr which we grep for"
-        ${pkgs.nodejs}/bin/node ./test1.js
-
-        set +x
-        if [ $? -ne 0 ]; then
-          echo "test1.js execution failed -> unit test failed, please fix"
-          exit 1;
-        else
-          echo "test1.js execution seems to work! very good."
-        fi
-        echo "================= /testing json_c using node ================="
-      '';
-    });
-
-  libxml2 = (pkgs.libxml2.override {
-    stdenv = emscriptenStdenv;
-    pythonSupport = false;
-  }).overrideAttrs
-    (old: {
-      propagatedBuildInputs = [ zlib ];
-      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkg-config ];
-
-      # just override it with nothing so it does not fail
-      autoreconfPhase = "echo autoreconfPhase not used...";
-      configurePhase = ''
-        HOME=$TMPDIR
-        mkdir -p .emscriptencache
-        export EM_CACHE=$(pwd)/.emscriptencache
-        emconfigure ./configure --prefix=$out --without-python
-      '';
-      checkPhase = ''
-        echo "================= testing libxml2 using node ================="
-
-        echo "Compiling a custom test"
-        set -x
-        emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
-        ./.libs/''
-      + pkgs.lib.optionalString pkgs.stdenv.isDarwin "libxml2.dylib "
-      + pkgs.lib.optionalString (!pkgs.stdenv.isDarwin) "libxml2.a "
-      + '' `pkg-config zlib --cflags` `pkg-config zlib --libs` -o ./xmllint.test.js \
-        --embed-file ./test/xmlid/id_err1.xml
-
-        echo "Using node to execute the test which basically outputs an error on stderr which we grep for"
-        ${pkgs.nodejs}/bin/node ./xmllint.test.js --noout test/xmlid/id_err1.xml 2>&1 | grep 0bar
-
-        set +x
-        if [ $? -ne 0 ]; then
-          echo "xmllint unit test failed, please fix this package"
-          exit 1;
-        else
-          echo "since there is no stupid text containing 'foo xml:id' it seems to work! very good."
-        fi
-        echo "================= /testing libxml2 using node ================="
-      '';
-    });
-
-  xmlmirror = pkgs.buildEmscriptenPackage rec {
-    pname = "xmlmirror";
-    version = "unstable-2016-06-05";
-
-    buildInputs = [ libtool gnumake libxml2 nodejs openjdk json_c ];
-    nativeBuildInputs = [ pkg-config zlib autoconf automake ];
-
-    src = pkgs.fetchgit {
-      url = "https://gitlab.com/odfplugfest/xmlmirror.git";
-      rev = "4fd7e86f7c9526b8f4c1733e5c8b45175860a8fd";
-      sha256 = "1jasdqnbdnb83wbcnyrp32f36w3xwhwp0wq8lwwmhqagxrij1r4b";
-    };
-
-    configurePhase = ''
-      rm -f fastXmlLint.js*
-      # a fix for ERROR:root:For asm.js, TOTAL_MEMORY must be a multiple of 16MB, was 234217728
-      # https://gitlab.com/odfplugfest/xmlmirror/issues/8
-      sed -e "s/TOTAL_MEMORY=234217728/TOTAL_MEMORY=268435456/g" -i Makefile.emEnv
-      # https://github.com/kripken/emscripten/issues/6344
-      # https://gitlab.com/odfplugfest/xmlmirror/issues/9
-      sed -e "s/\$(JSONC_LDFLAGS) \$(ZLIB_LDFLAGS) \$(LIBXML20_LDFLAGS)/\$(JSONC_LDFLAGS) \$(LIBXML20_LDFLAGS) \$(ZLIB_LDFLAGS) /g" -i Makefile.emEnv
-      # https://gitlab.com/odfplugfest/xmlmirror/issues/11
-      sed -e "s/-o fastXmlLint.js/-s EXTRA_EXPORTED_RUNTIME_METHODS='[\"ccall\", \"cwrap\"]' -o fastXmlLint.js/g" -i Makefile.emEnv
-      mkdir -p .emscriptencache
-      export EM_CACHE=$(pwd)/.emscriptencache
-    '';
-
-    buildPhase = ''
-      HOME=$TMPDIR
-      make -f Makefile.emEnv
-    '';
-
-    outputs = [ "out" "doc" ];
-
-    installPhase = ''
-      mkdir -p $out/share
-      mkdir -p $doc/share/${pname}
-
-      cp Demo* $out/share
-      cp -R codemirror-5.12 $out/share
-      cp fastXmlLint.js* $out/share
-      cp *.xsd $out/share
-      cp *.js $out/share
-      cp *.xhtml $out/share
-      cp *.html $out/share
-      cp *.json $out/share
-      cp *.rng $out/share
-      cp README.md $doc/share/${pname}
-    '';
-    checkPhase = ''
-    '';
-  };
-
-  zlib = (pkgs.zlib.override {
-    stdenv = pkgs.emscriptenStdenv;
-  }).overrideAttrs
-    (old: {
-      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkg-config ];
-      # we need to reset this setting!
-      env = (old.env or { }) // { NIX_CFLAGS_COMPILE = ""; };
-      dontStrip = true;
-      outputs = [ "out" ];
-      buildPhase = ''
-        emmake make
-      '';
-      installPhase = ''
-        emmake make install
-      '';
-      checkPhase = ''
-        echo "================= testing zlib using node ================="
-
-        echo "Compiling a custom test"
-        set -x
-        emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 test/example.c -DZ_SOLO \
-        -L. libz.a -I . -o example.js
-
-        echo "Using node to execute the test"
-        ${pkgs.nodejs}/bin/node ./example.js
-
-        set +x
-        if [ $? -ne 0 ]; then
-          echo "test failed for some reason"
-          exit 1;
-        else
-          echo "it seems to work! very good."
-        fi
-        echo "================= /testing zlib using node ================="
-      '';
-
-      postPatch = pkgs.lib.optionalString pkgs.stdenv.isDarwin ''
-        substituteInPlace configure \
-          --replace '/usr/bin/libtool' 'ar' \
-          --replace 'AR="libtool"' 'AR="ar"' \
-          --replace 'ARFLAGS="-o"' 'ARFLAGS="-r"'
-      '';
-    });
-
-}
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 3c6feba6b812..2c79b41962c8 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -77,6 +77,19 @@ let
     zlib = nativePlatforms;
   };
 
+  emscriptenCommon = {
+    gmp = nativePlatforms;
+    boehmgc = nativePlatforms;
+    hello = nativePlatforms;
+    zlib = nativePlatforms;
+    openssl = nativePlatforms;
+    libxml2 = nativePlatforms;
+    iconv = nativePlatforms;
+    json_c = nativePlatforms;
+    sqlite = nativePlatforms;
+    ncurses = nativePlatforms;
+  };
+
   darwinCommon = {
     buildPackages.binutils = darwin;
   };
@@ -209,6 +222,7 @@ in
   android32 = mapTestOnCross lib.systems.examples.armv7a-android-prebuilt linuxCommon;
 
   wasi32 = mapTestOnCross lib.systems.examples.wasi32 wasiCommon;
+  emscripten = mapTestOnCross lib.systems.examples.emscripten emscriptenCommon;
 
   msp430 = mapTestOnCross lib.systems.examples.msp430 embedded;
   mmix = mapTestOnCross lib.systems.examples.mmix embedded;
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 0a138947e8da..03e2088a3f6c 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -6,7 +6,7 @@
 # run-time) of a package to a consumer that isn't used to thinking so cleverly.
 #
 # The solution is to splice the package sets together as we do below, so every
-# `callPackage`d expression in fact gets both versions. Each# derivation (and
+# `callPackage`d expression in fact gets both versions. Each derivation (and
 # each derivation's outputs) consists of the run-time version, augmented with a
 # `__spliced.buildHost` field for the build-time version, and `__spliced.hostTarget` field for the
 # run-time version.
