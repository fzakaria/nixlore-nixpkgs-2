From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodejs: nixpkgs-fmt
Date: Tue, 03 Aug 2021 12:09:33 +0000
Message-ID: <132543.patch.9b779bc3ae35@nixpkgs.nixlore.dev>
In-Reply-To: <132543@nixpkgs.nixlore.dev>
References: <132543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132543/commits/9b779bc3ae35746aba34fba76e329d3cb9c906c3
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 202 ++++++++++++++-----------
 1 file changed, 112 insertions(+), 90 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 0e52dd5f8040..55ef7bbf1893 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -1,15 +1,33 @@
-{ lib, stdenv, fetchurl, openssl, python, zlib, libuv, util-linux, http-parser
-, pkg-config, which
-# Updater dependencies
-, writeScript, coreutils, gnugrep, jq, curl, common-updater-scripts, nix, runtimeShell
+{ lib
+, stdenv
+, fetchurl
+, openssl
+, python
+, zlib
+, libuv
+, util-linux
+, http-parser
+, pkg-config
+, which
+  # Updater dependencies
+, writeScript
+, coreutils
+, gnugrep
+, jq
+, curl
+, common-updater-scripts
+, nix
+, runtimeShell
 , gnupg
-, darwin, xcbuild
-, procps, icu
+, darwin
+, xcbuild
+, procps
+, icu
 }:
 
 with lib;
 
-{ enableNpm ? true, version, sha256, patches ? [] } @args:
+{ enableNpm ? true, version, sha256, patches ? [ ] } @args:
 
 let
   inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
@@ -23,14 +41,16 @@ let
 
   sharedLibDeps = { inherit openssl zlib libuv; } // (optionalAttrs useSharedHttpParser { inherit http-parser; });
 
-  sharedConfigureFlags = concatMap (name: [
-    "--shared-${name}"
-    "--shared-${name}-libpath=${getLib sharedLibDeps.${name}}/lib"
-    /** Closure notes: we explicitly avoid specifying --shared-*-includes,
-     *  as that would put the paths into bin/nodejs.
-     *  Including pkg-config in build inputs would also have the same effect!
-     */
-  ]) (builtins.attrNames sharedLibDeps) ++ [
+  sharedConfigureFlags = concatMap
+    (name: [
+      "--shared-${name}"
+      "--shared-${name}-libpath=${getLib sharedLibDeps.${name}}/lib"
+      /** Closure notes: we explicitly avoid specifying --shared-*-includes,
+        *  as that would put the paths into bin/nodejs.
+        *  Including pkg-config in build inputs would also have the same effect!
+      */
+    ])
+    (builtins.attrNames sharedLibDeps) ++ [
     "--with-intl=system-icu"
   ];
 
@@ -42,26 +62,28 @@ let
   extraConfigFlags = optionals (!enableNpm) [ "--without-npm" ];
 in
 
-  stdenv.mkDerivation {
-    inherit version;
+stdenv.mkDerivation {
+  inherit version;
 
-    name = "${baseName}-${version}";
+  name = "${baseName}-${version}";
 
-    src = fetchurl {
-      url = "https://nodejs.org/dist/v${version}/node-v${version}.tar.xz";
-      inherit sha256;
-    };
+  src = fetchurl {
+    url = "https://nodejs.org/dist/v${version}/node-v${version}.tar.xz";
+    inherit sha256;
+  };
 
-    buildInputs = optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
-      ++ [ zlib libuv openssl http-parser icu ];
+  buildInputs = optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
+    ++ [ zlib libuv openssl http-parser icu ];
 
-    nativeBuildInputs = [ which pkg-config python ]
-      ++ optionals stdenv.isDarwin [ xcbuild ];
+  nativeBuildInputs = [ which pkg-config python ]
+    ++ optionals stdenv.isDarwin [ xcbuild ];
 
-    configureFlags = let
+  configureFlags =
+    let
       isCross = stdenv.hostPlatform != stdenv.buildPlatform;
       inherit (stdenv.hostPlatform) gcc isAarch32;
-    in sharedConfigureFlags ++ [
+    in
+    sharedConfigureFlags ++ [
       "--without-dtrace"
     ] ++ (optionals isCross [
       "--cross-compiling"
@@ -75,75 +97,75 @@ in
       "--dest-cpu=arm"
     ]) ++ extraConfigFlags;
 
-    configurePlatforms = [];
+  configurePlatforms = [ ];
 
-    dontDisableStatic = true;
+  dontDisableStatic = true;
 
-    enableParallelBuilding = true;
+  enableParallelBuilding = true;
 
-    passthru.interpreterName = "nodejs";
+  passthru.interpreterName = "nodejs";
 
-    setupHook = ./setup-hook.sh;
+  setupHook = ./setup-hook.sh;
 
-    pos = builtins.unsafeGetAttrPos "version" args;
+  pos = builtins.unsafeGetAttrPos "version" args;
 
-    inherit patches;
+  inherit patches;
 
-    postPatch = ''
-      patchShebangs .
+  postPatch = ''
+    patchShebangs .
 
-      # fix tests
-      for a in test/parallel/test-child-process-env.js \
-               test/parallel/test-child-process-exec-env.js \
-               test/parallel/test-child-process-default-options.js \
-               test/fixtures/syntax/good_syntax_shebang.js \
-               test/fixtures/syntax/bad_syntax_shebang.js ; do
-        substituteInPlace $a \
-          --replace "/usr/bin/env" "${coreutils}/bin/env"
-      done
-    '' + optionalString stdenv.isDarwin ''
-      sed -i 's/raise.*No Xcode or CLT version detected.*/version = "7.0.0"/' tools/gyp/pylib/gyp/xcode_emulation.py
-      sed -i -e "s|tr1/type_traits|type_traits|g" \
-             -e "s|std::tr1|std|" src/util.h
-    '';
-
-    checkInputs = [ procps ];
-    doCheck = false; # fails 4 out of 1453 tests
-
-    postInstall = ''
-      PATH=$out/bin:$PATH patchShebangs $out
-
-      ${optionalString (enableNpm && stdenv.hostPlatform == stdenv.buildPlatform) ''
-        mkdir -p $out/share/bash-completion/completions/
-        $out/bin/npm completion > $out/share/bash-completion/completions/npm
-        for dir in "$out/lib/node_modules/npm/man/"*; do
-          mkdir -p $out/share/man/$(basename "$dir")
-          for page in "$dir"/*; do
-            ln -rs $page $out/share/man/$(basename "$dir")
-          done
+    # fix tests
+    for a in test/parallel/test-child-process-env.js \
+             test/parallel/test-child-process-exec-env.js \
+             test/parallel/test-child-process-default-options.js \
+             test/fixtures/syntax/good_syntax_shebang.js \
+             test/fixtures/syntax/bad_syntax_shebang.js ; do
+      substituteInPlace $a \
+        --replace "/usr/bin/env" "${coreutils}/bin/env"
+    done
+  '' + optionalString stdenv.isDarwin ''
+    sed -i 's/raise.*No Xcode or CLT version detected.*/version = "7.0.0"/' tools/gyp/pylib/gyp/xcode_emulation.py
+    sed -i -e "s|tr1/type_traits|type_traits|g" \
+           -e "s|std::tr1|std|" src/util.h
+  '';
+
+  checkInputs = [ procps ];
+  doCheck = false; # fails 4 out of 1453 tests
+
+  postInstall = ''
+    PATH=$out/bin:$PATH patchShebangs $out
+
+    ${optionalString (enableNpm && stdenv.hostPlatform == stdenv.buildPlatform) ''
+      mkdir -p $out/share/bash-completion/completions/
+      $out/bin/npm completion > $out/share/bash-completion/completions/npm
+      for dir in "$out/lib/node_modules/npm/man/"*; do
+        mkdir -p $out/share/man/$(basename "$dir")
+        for page in "$dir"/*; do
+          ln -rs $page $out/share/man/$(basename "$dir")
         done
-      ''}
-
-      # install the missing headers for node-gyp
-      cp -r ${concatStringsSep " " copyLibHeaders} $out/include/node
-    '' + optionalString (stdenv.isDarwin && enableNpm) ''
-      sed -i 's/raise.*No Xcode or CLT version detected.*/version = "7.0.0"/' $out/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
-    '';
-
-    passthru.updateScript = import ./update.nix {
-      inherit writeScript coreutils gnugrep jq curl common-updater-scripts gnupg nix runtimeShell;
-      inherit lib;
-      inherit majorVersion;
-    };
-
-    meta = {
-      description = "Event-driven I/O framework for the V8 JavaScript engine";
-      homepage = "https://nodejs.org";
-      license = licenses.mit;
-      maintainers = with maintainers; [ goibhniu gilligan cko marsam ];
-      platforms = platforms.linux ++ platforms.darwin;
-      mainProgram = "node";
-    };
-
-    passthru.python = python; # to ensure nodeEnv uses the same version
+      done
+    ''}
+
+    # install the missing headers for node-gyp
+    cp -r ${concatStringsSep " " copyLibHeaders} $out/include/node
+  '' + optionalString (stdenv.isDarwin && enableNpm) ''
+    sed -i 's/raise.*No Xcode or CLT version detected.*/version = "7.0.0"/' $out/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
+  '';
+
+  passthru.updateScript = import ./update.nix {
+    inherit writeScript coreutils gnugrep jq curl common-updater-scripts gnupg nix runtimeShell;
+    inherit lib;
+    inherit majorVersion;
+  };
+
+  meta = {
+    description = "Event-driven I/O framework for the V8 JavaScript engine";
+    homepage = "https://nodejs.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ goibhniu gilligan cko marsam ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "node";
+  };
+
+  passthru.python = python; # to ensure nodeEnv uses the same version
 }
