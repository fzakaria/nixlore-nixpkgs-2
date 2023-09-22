From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] build-support/go: add makeGoPlatform and Go platform concept
Date: Fri, 22 Sep 2023 20:44:00 +0000
Message-ID: <256761.patch.f5ca3ceda325@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761/commits/f5ca3ceda325bf1da7ae6d48b6726f171b06a61b
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds top-level goPlatform attribute and updates
buildGo{Module,Package} to use goPlatform instead of go package
attributes for GOOS/GOARCH and other variables.
---
 pkgs/build-support/go/lib/default.nix | 42 ++++++++++++++++++++++++
 pkgs/build-support/go/module.nix      | 30 +++++++++++------
 pkgs/build-support/go/package.nix     | 38 ++++++++++++++--------
 pkgs/build-support/go/platform.nix    | 19 +++++++++++
 pkgs/top-level/all-packages.nix       | 47 ++++++++++++---------------
 5 files changed, 126 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/build-support/go/lib/default.nix
 create mode 100644 pkgs/build-support/go/platform.nix

diff --git a/pkgs/build-support/go/lib/default.nix b/pkgs/build-support/go/lib/default.nix
new file mode 100644
index 000000000000..7448d7a083c5
--- /dev/null
+++ b/pkgs/build-support/go/lib/default.nix
@@ -0,0 +1,42 @@
+{ lib, ... }:
+lib.makeExtensible (self: {
+  toGOOS = platform:
+    if platform.isAndroid then "android"
+    else if platform.isWasi then "wasip1"
+    else if platform.isWasm then "js"
+    else platform.parsed.kernel.name;
+
+  toGOARCH = platform:
+    if platform.isx86_32 then "386"
+    else if platform.isx86_64 then "amd64"
+    else if platform.isAarch32 then "arm"
+    else if platform.isAarch64 then "arm64"
+    else if platform.isLoongArch64 then "loong64"
+    else if platform.isMips then
+      "mips"
+      + lib.optionalString platform.is64bit "64"
+      + lib.optionalString platform.isLittleEndian "le"
+    else if platform.isPower64 then
+      "ppc64" + lib.optionalString platform.isLittleEndian "le"
+    # Go does not support 32-bit WASM. See https://go.dev/issue/63131
+    else if platform.isWasm && platform.is64bit then "wasm"
+    else platform.parsed.cpu.name;
+
+  # Returns Go environment variables to build for the given platform.
+  toGoEnv = platform: {
+    GOOS = self.toGOOS platform;
+    GOARCH = self.toGOARCH platform;
+  } // lib.optionalAttrs (platform.isAarch32) {
+    GOARM = toString (lib.intersectLists [ (platform.parsed.cpu.version or "") ] [ "5" "6" "7" ]);
+  } // (platform.go or { });
+
+  # Allows detecting whether Go will install binaries under ${GOOS}_${GOARCH}
+  # subdirectory (that is, whether we are cross-compiling).
+  isCross = build: host:
+    let
+      GOHOSTOS = build.GOOS;
+      GOHOSTARCH = build.GOARCH;
+      inherit (host) GOOS GOARCH;
+    in
+    GOHOSTOS != GOOS || GOHOSTARCH != GOARCH;
+})
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 09b43063fb96..687578f2fa2c 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -1,4 +1,4 @@
-{ go, cacert, git, lib, stdenv }:
+{ go, goPlatform, cacert, git, lib, stdenv }:
 
 { name ? "${args'.pname}-${args'.version}"
 , src
@@ -32,7 +32,7 @@
   # IE: programs coupled with the compiler
 , allowGoReference ? false
 
-, CGO_ENABLED ? go.CGO_ENABLED
+, CGO_ENABLED ? goPlatform.host.env.CGO_ENABLED or true
 
 , meta ? { }
 
@@ -50,7 +50,9 @@ assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGo
 assert (args' ? vendorHash && args' ? vendorSha256) -> throw "both `vendorHash` and `vendorSha256` set. only one can be set.";
 
 let
-  args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "vendorHash" ];
+  args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "vendorHash" "CGO_ENABLED" ];
+
+  inherit (goPlatform.host.env) GOOS GOARCH;
 
   GO111MODULE = "on";
   GOTOOLCHAIN = "local";
@@ -62,8 +64,10 @@ let
     nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ go git cacert ];
 
     inherit (args) src;
-    inherit (go) GOOS GOARCH;
-    inherit GO111MODULE GOTOOLCHAIN;
+
+    env = goPlatform.host.env // {
+      inherit GO111MODULE GOTOOLCHAIN;
+    };
 
     # The following inheritence behavior is not trivial to expect, and some may
     # argue it's not ideal. Changing it may break vendor hashes in Nixpkgs and
@@ -149,10 +153,16 @@ let
   package = stdenv.mkDerivation (args // {
     nativeBuildInputs = [ go ] ++ nativeBuildInputs;
 
-    inherit (go) GOOS GOARCH;
+    env = goPlatform.host.env // {
+      inherit CGO_ENABLED GO111MODULE GOTOOLCHAIN;
+      GOFLAGS = lib.concatStringsSep " " (
+        lib.optionals (goPlatform.host.env ? GOFLAGS) [ goPlatform.host.env.GOFLAGS ]
+        ++ lib.optionals (!proxyVendor) [ "-mod=vendor" ]
+        ++ lib.optionals (!allowGoReference) [ "-trimpath" ]
+      );
+    } // (args.env or { });
 
-    GOFLAGS = lib.optionals (!proxyVendor) [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
-    inherit CGO_ENABLED enableParallelBuilding GO111MODULE GOTOOLCHAIN;
+    inherit enableParallelBuilding;
 
     configurePhase = args.configurePhase or (''
       runHook preConfigure
@@ -247,10 +257,10 @@ let
         echo "Building subPackage $pkg"
         buildGoDir install "$pkg"
       done
-    '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    '' + lib.optionalString (goPlatform.isCross) ''
       # normalize cross-compiled builds w.r.t. native builds
       (
-        dir=$GOPATH/bin/${go.GOOS}_${go.GOARCH}
+        dir=$GOPATH/bin/${GOOS}_${GOARCH}
         if [[ -n "$(shopt -s nullglob; echo $dir/*)" ]]; then
           mv $dir/* $dir/..
         fi
diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
index 7e099b76f0b7..82954d33cf55 100644
--- a/pkgs/build-support/go/package.nix
+++ b/pkgs/build-support/go/package.nix
@@ -1,4 +1,4 @@
-{ go, govers, lib, fetchgit, fetchhg, fetchbzr, rsync
+{ go, goPlatform, govers, lib, fetchgit, fetchhg, fetchbzr, rsync
 , fetchFromGitHub, stdenv }:
 
 { buildInputs ? []
@@ -35,7 +35,7 @@
 # IE: programs coupled with the compiler
 , allowGoReference ? false
 
-, CGO_ENABLED ? go.CGO_ENABLED
+, CGO_ENABLED ? goPlatform.host.env.CGO_ENABLED or true
 
 # needed for buildFlags{,Array} warning
 , buildFlags ? ""
@@ -69,27 +69,37 @@ let
   importGodeps = { depsFile }:
     map dep2src (import depsFile);
 
+  inherit (goPlatform.host.env) GOOS GOARCH;
+  GOHOSTOS = goPlatform.build.env.GOOS;
+  GOHOSTARCH = goPlatform.build.env.GOARCH;
+
+  # Before `goPlatform` was introduced, we exposed these attributes from `go`
+  # package. Set default values that used to be there for compatibility.
+  GO386 = goPlatform.host.env.GO386 or "softfloat";
+  GOARM = goPlatform.host.env.GOARM or "";
+
   goPath = if goDeps != null then importGodeps { depsFile = goDeps; } ++ extraSrcs
                              else extraSrcs;
   package = stdenv.mkDerivation (
-    (builtins.removeAttrs args [ "goPackageAliases" "disabled" "extraSrcs"]) // {
+    (builtins.removeAttrs args [ "goPackageAliases" "disabled" "extraSrcs" "CGO_ENABLED" ]) // {
 
     nativeBuildInputs = [ go ]
       ++ (lib.optional (!dontRenameImports) govers) ++ nativeBuildInputs;
     buildInputs = buildInputs;
 
-    inherit (go) GOOS GOARCH GO386;
-
-    GOHOSTARCH = go.GOHOSTARCH or null;
-    GOHOSTOS = go.GOHOSTOS or null;
+    env = goPlatform.host.env // {
+      inherit CGO_ENABLED GOHOSTOS GOHOSTARCH GO386 GOARM;
 
-    inherit CGO_ENABLED enableParallelBuilding;
+      GO111MODULE = "off";
+      GOTOOLCHAIN = "local";
 
-    GO111MODULE = "off";
-    GOTOOLCHAIN = "local";
-    GOFLAGS = lib.optionals (!allowGoReference) [ "-trimpath" ];
+      GOFLAGS = lib.concatStringsSep " " (
+        lib.optionals (goPlatform.host.env ? GOFLAGS) [ goPlatform.host.env.GOFLAGS ]
+        ++ lib.optionals (!allowGoReference) [ "-trimpath" ]
+      );
+    } // (args.env or { });
 
-    GOARM = toString (lib.intersectLists [(stdenv.hostPlatform.parsed.cpu.version or "")] ["5" "6" "7"]);
+    inherit enableParallelBuilding;
 
     configurePhase = args.configurePhase or (''
       runHook preConfigure
@@ -214,10 +224,10 @@ let
         echo "Building subPackage $pkg"
         buildGoDir install "$pkg"
       done
-    '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    '' + lib.optionalString (goPlatform.isCross) ''
       # normalize cross-compiled builds w.r.t. native builds
       (
-        dir=$NIX_BUILD_TOP/go/bin/${go.GOOS}_${go.GOARCH}
+        dir=$NIX_BUILD_TOP/go/bin/${GOOS}_${GOARCH}
         if [[ -n "$(shopt -s nullglob; echo $dir/*)" ]]; then
           mv $dir/* $dir/..
         fi
diff --git a/pkgs/build-support/go/platform.nix b/pkgs/build-support/go/platform.nix
new file mode 100644
index 000000000000..fea783461030
--- /dev/null
+++ b/pkgs/build-support/go/platform.nix
@@ -0,0 +1,19 @@
+{ lib, stdenv, callPackage }@prev:
+{ go }:
+let
+  # Pass go to lib so functions can implement version-specific behavior.
+  lib' = import ./lib { inherit lib go; };
+  inherit (lib') toGoEnv isCross;
+in
+lib.makeExtensible (goPlatform: {
+  buildGoModule = callPackage ./module.nix { inherit go goPlatform; };
+  buildGoPackage = callPackage ./package.nix { inherit go goPlatform; };
+
+  build.env = toGoEnv stdenv.buildPlatform;
+  host.env = toGoEnv stdenv.hostPlatform;
+  target.env = toGoEnv stdenv.targetPlatform;
+
+  isCross = isCross
+    goPlatform.build.env
+    goPlatform.host.env;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2c5bbe15974..394c79dc0133 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26059,54 +26059,49 @@ with pkgs;
 
   ### DEVELOPMENT / GO
 
+  makeGoPlatform = callPackage ../build-support/go/platform.nix {
+    # requires a newer Apple SDK
+    inherit (darwin.apple_sdk_11_0) callPackage;
+  };
+
   # the unversioned attributes should always point to the same go version
   go = go_1_20;
-  buildGoModule = buildGo120Module;
-  buildGoPackage = buildGo120Package;
+  goPlatform = goPlatform_1_20;
+  inherit (goPlatform)
+    buildGoModule
+    buildGoPackage;
 
   # requires a newer Apple SDK
   go_1_18 = darwin.apple_sdk_11_0.callPackage ../development/compilers/go/1.18.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) Foundation Security;
   };
-  buildGo118Module = darwin.apple_sdk_11_0.callPackage ../build-support/go/module.nix {
-    go = buildPackages.go_1_18;
-  };
-  buildGo118Package = darwin.apple_sdk_11_0.callPackage ../build-support/go/package.nix{
-    go = buildPackages.go_1_18;
-  };
+  goPlatform_1_18 = makeGoPlatform { go = buildPackages.go_1_18; };
+  buildGo118Module = goPlatform_1_18.buildGoModule;
+  buildGo118Package = goPlatform_1_18.buildGoPackage;
 
   # requires a newer Apple SDK
   go_1_19 = darwin.apple_sdk_11_0.callPackage ../development/compilers/go/1.19.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) Foundation Security;
   };
-  buildGo119Module = darwin.apple_sdk_11_0.callPackage ../build-support/go/module.nix {
-    go = buildPackages.go_1_19;
-  };
-  buildGo119Package = darwin.apple_sdk_11_0.callPackage ../build-support/go/package.nix {
-    go = buildPackages.go_1_19;
-  };
+  goPlatform_1_19 = makeGoPlatform { go = buildPackages.go_1_19; };
+  buildGo119Module = goPlatform_1_19.buildGoModule;
+  buildGo119Package = goPlatform_1_19.buildGoPackage;
 
   # requires a newer Apple SDK
   go_1_20 = darwin.apple_sdk_11_0.callPackage ../development/compilers/go/1.20.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) Foundation Security;
   };
-  buildGo120Module = darwin.apple_sdk_11_0.callPackage ../build-support/go/module.nix {
-    go = buildPackages.go_1_20;
-  };
-  buildGo120Package = darwin.apple_sdk_11_0.callPackage ../build-support/go/package.nix {
-    go = buildPackages.go_1_20;
-  };
+  goPlatform_1_20 = makeGoPlatform { go = buildPackages.go_1_20; };
+  buildGo120Module = goPlatform_1_20.buildGoModule;
+  buildGo120Package = goPlatform_1_20.buildGoPackage;
 
   # requires a newer Apple SDK
   go_1_21 = darwin.apple_sdk_11_0.callPackage ../development/compilers/go/1.21.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) Foundation Security;
   };
-  buildGo121Module = darwin.apple_sdk_11_0.callPackage ../build-support/go/module.nix {
-    go = buildPackages.go_1_21;
-  };
-  buildGo121Package = darwin.apple_sdk_11_0.callPackage ../build-support/go/package.nix {
-    go = buildPackages.go_1_21;
-  };
+  goPlatform_1_21 = makeGoPlatform { go = buildPackages.go_1_21; };
+  buildGo121Module = goPlatform_1_21.buildGoModule;
+  buildGo121Package = goPlatform_1_21.buildGoPackage;
 
   go2nix = callPackage ../development/tools/go2nix { };
 
