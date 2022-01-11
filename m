From: "wchresta" <34962284+wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Idris2: Split builtin packages into outputs
Date: Tue, 11 Jan 2022 20:45:32 +0000
Message-ID: <154649.patch.3ca9ce2814f3@nixpkgs.nixlore.dev>
In-Reply-To: <154649@nixpkgs.nixlore.dev>
References: <154649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154649/commits/3ca9ce2814f32819f1271426f2d4ad2fc17b0f58
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now offer idris2Packages similar to idris. The set idris2Packages
now offers all builtin packages like base, contrib and, network
separately. We also offer a with-packages, which allows to easily
merge multiple idris2 packages with the idris2 binary.

This is the first step to bring a proper package infrastructure to
idris2. We do not, yet, offer a nice way to compile idris2 packages to
be used with with-packages, yet.
---
 pkgs/development/compilers/idris2/default.nix |  97 ---------------
 pkgs/development/compilers/idris2/tests.nix   |  68 -----------
 pkgs/development/idris2-modules/default.nix   |  18 +++
 .../idris2-modules/idris2-compiler-tests.nix  |  68 +++++++++++
 .../idris2-modules/idris2-compiler.nix        | 114 ++++++++++++++++++
 .../idris2-modules/with-packages.nix          |  18 +++
 pkgs/top-level/all-packages.nix               |   4 +-
 7 files changed, 221 insertions(+), 166 deletions(-)
 delete mode 100644 pkgs/development/compilers/idris2/default.nix
 delete mode 100644 pkgs/development/compilers/idris2/tests.nix
 create mode 100644 pkgs/development/idris2-modules/default.nix
 create mode 100644 pkgs/development/idris2-modules/idris2-compiler-tests.nix
 create mode 100644 pkgs/development/idris2-modules/idris2-compiler.nix
 create mode 100644 pkgs/development/idris2-modules/with-packages.nix

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
deleted file mode 100644
index 9c7a9e53a2e6..000000000000
--- a/pkgs/development/compilers/idris2/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-# Almost 1:1 copy of idris2's nix/platform.nix. Some work done in their flake.nix
-# we do here instead.
-{ stdenv
-, lib
-, chez
-, chez-racket
-, clang
-, gmp
-, fetchFromGitHub
-, makeWrapper
-, gambit
-, nodejs
-, zsh
-, callPackage
-}:
-
-# NOTICE: An `idris2WithPackages` is available at: https://github.com/claymager/idris2-pkgs
-
-let
-  # Taken from Idris2/idris2/flake.nix. Check if the idris2 project does it this
-  # way, still, every now and then.
-  platformChez = if stdenv.system == "x86_64-linux" then chez else chez-racket;
-# Uses scheme to bootstrap the build of idris2
-in stdenv.mkDerivation rec {
-  pname = "idris2";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "idris-lang";
-    repo = "Idris2";
-    rev = "v${version}";
-    sha256 = "sha256-6CTn8o5geWSesXO7vTrrV/2EOQ3f+nPQ2M5cem13ZSY=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [ makeWrapper clang platformChez ]
-    ++ lib.optional stdenv.isDarwin [ zsh ];
-  buildInputs = [ platformChez gmp ];
-
-  prePatch = ''
-    patchShebangs --build tests
-  '';
-
-  makeFlags = [ "PREFIX=$(out)" ]
-    ++ lib.optional stdenv.isDarwin "OS=";
-
-  # The name of the main executable of pkgs.chez is `scheme`
-  buildFlags = [ "bootstrap" "SCHEME=scheme" ];
-
-  checkTarget = "test";
-  checkInputs = [ gambit nodejs ]; # racket ];
-  checkFlags = [ "INTERACTIVE=" ];
-
-  # TODO: Move this into its own derivation, such that this can be changed
-  #       without having to recompile idris2 every time.
-  postInstall = let
-    name = "${pname}-${version}";
-    globalLibraries = [
-      "\\$HOME/.nix-profile/lib/${name}"
-      "/run/current-system/sw/lib/${name}"
-      "$out/${name}"
-    ];
-    globalLibrariesPath = builtins.concatStringsSep ":" globalLibraries;
-  in ''
-    # Remove existing idris2 wrapper that sets incorrect LD_LIBRARY_PATH
-    rm $out/bin/idris2
-    # The only thing we need from idris2_app is the actual binary
-    mv $out/bin/idris2_app/idris2.so $out/bin/idris2
-    rm $out/bin/idris2_app/*
-    rmdir $out/bin/idris2_app
-    # idris2 needs to find scheme at runtime to compile
-    # idris2 installs packages with --install into the path given by
-    #   IDRIS2_PREFIX. We set that to a default of ~/.idris2, to mirror the
-    #   behaviour of the standard Makefile install.
-    # TODO: Make support libraries their own derivation such that
-    #       overriding LD_LIBRARY_PATH is unnecessary
-    wrapProgram "$out/bin/idris2" \
-      --set-default CHEZ "${platformChez}/bin/scheme" \
-      --run 'export IDRIS2_PREFIX=''${IDRIS2_PREFIX-"$HOME/.idris2"}' \
-      --suffix IDRIS2_LIBS ':' "$out/${name}/lib" \
-      --suffix IDRIS2_DATA ':' "$out/${name}/support" \
-      --suffix IDRIS2_PACKAGE_PATH ':' "${globalLibrariesPath}" \
-      --suffix DYLD_LIBRARY_PATH ':' "$out/${name}/lib" \
-      --suffix LD_LIBRARY_PATH ':' "$out/${name}/lib"
-  '';
-
-  # Run package tests
-  passthru.tests = callPackage ./tests.nix { inherit pname; };
-
-  meta = {
-    description = "A purely functional programming language with first class types";
-    homepage = "https://github.com/idris-lang/Idris2";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ fabianhjr wchresta ];
-    inherit (chez.meta) platforms;
-  };
-}
diff --git a/pkgs/development/compilers/idris2/tests.nix b/pkgs/development/compilers/idris2/tests.nix
deleted file mode 100644
index a8d48c26ca6f..000000000000
--- a/pkgs/development/compilers/idris2/tests.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ stdenv, lib, pname, idris2, zsh }:
-
-let
-  testCompileAndRun = {testName, code, want, packages ? []}: let
-      packageString = builtins.concatStringsSep " " (map (p: "--package " + p) packages);
-    in stdenv.mkDerivation {
-      name = "${pname}-${testName}";
-      meta.timeout = 60;
-
-      # with idris2 compiled binaries assume zsh is available on darwin, but that
-      # is not the case with pure nix environments. Thus, we need to include zsh
-      # when we build for darwin in tests. While this is impure, this is also what
-      # we find in real darwin hosts.
-      nativeBuildInputs = lib.optional stdenv.isDarwin [ zsh ];
-
-      buildCommand = ''
-        set -eo pipefail
-
-        cat > packageTest.idr <<HERE
-        ${code}
-        HERE
-
-        ${idris2}/bin/idris2 ${packageString} -o packageTest packageTest.idr
-
-        GOT=$(./build/exec/packageTest)
-
-        if [ "$GOT" = "${want}" ]; then
-          echo "${testName} SUCCESS: '$GOT' = '${want}'"
-        else
-          >&2 echo "Got '$GOT', want: '${want}'"
-          exit 1
-        fi
-
-        touch $out
-      '';
-    };
-in {
-  # Simple hello world compiles, runs and outputs as expected
-  hello-world = testCompileAndRun {
-    testName = "hello-world";
-    code = ''
-      module Main
-
-      main : IO ()
-      main = putStrLn "Hello World!"
-    '';
-    want = "Hello World!";
-  };
-
-  # Data.Vect.Sort is available via --package contrib
-  use-contrib = testCompileAndRun {
-    testName = "use-contrib";
-    packages = [ "contrib" ];
-    code = ''
-      module Main
-
-      import Data.Vect
-      import Data.Vect.Sort  -- from contrib
-
-      vect : Vect 3 Int
-      vect = 3 :: 1 :: 5 :: Nil
-
-      main : IO ()
-      main = putStrLn $ show (sort vect)
-    '';
-    want = "[1, 3, 5]";
-  };
-}
diff --git a/pkgs/development/idris2-modules/default.nix b/pkgs/development/idris2-modules/default.nix
new file mode 100644
index 000000000000..8e7263d77fad
--- /dev/null
+++ b/pkgs/development/idris2-modules/default.nix
@@ -0,0 +1,18 @@
+{ callPackage, ... }:
+
+let
+  idris2-no-deps = callPackage ./idris2-compiler.nix { };
+
+  builtin = { inherit (idris2-no-deps) base contrib network prelude test; };
+
+  with-packages-no-deps = callPackage ./with-packages.nix {
+    idris2 = idris2-no-deps;
+  };
+in {
+  inherit idris2-no-deps builtin with-packages-no-deps;
+
+  with-packages = packages:
+    with-packages-no-deps (packages ++ (with builtin; [ prelude base ]));
+
+  builtins = builtins.attrValues builtin;
+}
diff --git a/pkgs/development/idris2-modules/idris2-compiler-tests.nix b/pkgs/development/idris2-modules/idris2-compiler-tests.nix
new file mode 100644
index 000000000000..a8d48c26ca6f
--- /dev/null
+++ b/pkgs/development/idris2-modules/idris2-compiler-tests.nix
@@ -0,0 +1,68 @@
+{ stdenv, lib, pname, idris2, zsh }:
+
+let
+  testCompileAndRun = {testName, code, want, packages ? []}: let
+      packageString = builtins.concatStringsSep " " (map (p: "--package " + p) packages);
+    in stdenv.mkDerivation {
+      name = "${pname}-${testName}";
+      meta.timeout = 60;
+
+      # with idris2 compiled binaries assume zsh is available on darwin, but that
+      # is not the case with pure nix environments. Thus, we need to include zsh
+      # when we build for darwin in tests. While this is impure, this is also what
+      # we find in real darwin hosts.
+      nativeBuildInputs = lib.optional stdenv.isDarwin [ zsh ];
+
+      buildCommand = ''
+        set -eo pipefail
+
+        cat > packageTest.idr <<HERE
+        ${code}
+        HERE
+
+        ${idris2}/bin/idris2 ${packageString} -o packageTest packageTest.idr
+
+        GOT=$(./build/exec/packageTest)
+
+        if [ "$GOT" = "${want}" ]; then
+          echo "${testName} SUCCESS: '$GOT' = '${want}'"
+        else
+          >&2 echo "Got '$GOT', want: '${want}'"
+          exit 1
+        fi
+
+        touch $out
+      '';
+    };
+in {
+  # Simple hello world compiles, runs and outputs as expected
+  hello-world = testCompileAndRun {
+    testName = "hello-world";
+    code = ''
+      module Main
+
+      main : IO ()
+      main = putStrLn "Hello World!"
+    '';
+    want = "Hello World!";
+  };
+
+  # Data.Vect.Sort is available via --package contrib
+  use-contrib = testCompileAndRun {
+    testName = "use-contrib";
+    packages = [ "contrib" ];
+    code = ''
+      module Main
+
+      import Data.Vect
+      import Data.Vect.Sort  -- from contrib
+
+      vect : Vect 3 Int
+      vect = 3 :: 1 :: 5 :: Nil
+
+      main : IO ()
+      main = putStrLn $ show (sort vect)
+    '';
+    want = "[1, 3, 5]";
+  };
+}
diff --git a/pkgs/development/idris2-modules/idris2-compiler.nix b/pkgs/development/idris2-modules/idris2-compiler.nix
new file mode 100644
index 000000000000..33fba3aa7271
--- /dev/null
+++ b/pkgs/development/idris2-modules/idris2-compiler.nix
@@ -0,0 +1,114 @@
+# Almost 1:1 copy of idris2's nix/platform.nix. Some work done in their flake.nix
+# we do here instead.
+{ stdenv
+, lib
+, chez
+, chez-racket
+, clang
+, gmp
+, fetchFromGitHub
+, makeWrapper
+, gambit
+, nodejs
+, zsh
+, callPackage
+}:
+
+# NOTICE: An `idris2WithPackages` is available at: https://github.com/claymager/idris2-pkgs
+
+let
+  # Taken from Idris2/idris2/flake.nix. Check if the idris2 project does it this
+  # way, still, every now and then.
+  platformChez = if stdenv.system == "x86_64-linux" then chez else chez-racket;
+
+  vendored-packages = [ "base" "contrib" "network" "prelude" "test" ];
+# Uses scheme to bootstrap the build of idris2
+in stdenv.mkDerivation rec {
+  pname = "idris2";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "idris-lang";
+    repo = "Idris2";
+    rev = "v${version}";
+    sha256 = "sha256-6CTn8o5geWSesXO7vTrrV/2EOQ3f+nPQ2M5cem13ZSY=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper clang platformChez ]
+    ++ lib.optional stdenv.isDarwin [ zsh ];
+  buildInputs = [ platformChez gmp ];
+
+  prePatch = ''
+    patchShebangs --build tests
+  '';
+
+  makeFlags = [ "PREFIX=$(out)" ]
+    ++ lib.optional stdenv.isDarwin "OS=";
+
+  # The name of the main executable of pkgs.chez is `scheme`
+  buildFlags = [ "bootstrap" "SCHEME=scheme" ];
+
+  checkTarget = "test";
+  checkInputs = [ gambit nodejs ]; # racket ];
+  checkFlags = [ "INTERACTIVE=" ];
+
+  outputs = [ "out" ] ++ vendored-packages;
+
+  # TODO: Move this into its own derivation, such that this can be changed
+  #       without having to recompile idris2 every time.
+  postInstall = let
+    name = "${pname}-${version}";
+    globalLibraries = [
+      "\\$HOME/.nix-profile/lib/${name}"
+      "/run/current-system/sw/lib/${name}"
+      "$out/${name}"
+    ];
+    globalLibrariesPath = builtins.concatStringsSep ":" globalLibraries;
+
+    moveVendoredPackage = pkg:
+      ''
+        mkdir -p ''$${pkg}/${name}
+        mv $out/${name}/${pkg}-${version} ''$${pkg}/${name}
+      '';
+    moveAllVendoredPackages = builtins.concatStringsSep "\n" (map moveVendoredPackage vendored-packages);
+  in ''
+    # Remove existing idris2 wrapper that sets incorrect LD_LIBRARY_PATH
+    rm $out/bin/idris2
+    # The only thing we need from idris2_app is the actual binary
+    mv $out/bin/idris2_app/idris2.so $out/bin/idris2
+    rm $out/bin/idris2_app/*
+    rmdir $out/bin/idris2_app
+
+    # Move packages into their own outputs
+    ${moveAllVendoredPackages}
+
+    # idris2 needs to find scheme at runtime to compile
+    # idris2 installs packages with --install into the path given by
+    #   IDRIS2_PREFIX. We set that to a default of ~/.idris2, to mirror the
+    #   behaviour of the standard Makefile install.
+    # TODO: Make support libraries their own derivation such that
+    #       overriding LD_LIBRARY_PATH is unnecessary
+    wrapProgram "$out/bin/idris2" \
+      --set-default CHEZ "${platformChez}/bin/scheme" \
+      --run 'export IDRIS2_PREFIX=''${IDRIS2_PREFIX-"$HOME/.idris2"}' \
+      --suffix IDRIS2_LIBS ':' "$out/${name}/lib" \
+      --suffix IDRIS2_DATA ':' "$out/${name}/support" \
+      --suffix IDRIS2_PACKAGE_PATH ':' "${globalLibrariesPath}" \
+      --suffix DYLD_LIBRARY_PATH ':' "$out/${name}/lib" \
+      --suffix LD_LIBRARY_PATH ':' "$out/${name}/lib"
+  '';
+
+  # Run package tests
+  passthru.tests = callPackage ./idris2-compiler-tests.nix { inherit pname; };
+
+  meta = {
+    description = "A purely functional programming language with first class types";
+    homepage = "https://github.com/idris-lang/Idris2";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fabianhjr wchresta ];
+    inherit (chez.meta) platforms;
+
+    outputsToInstall = outputs;
+  };
+}
diff --git a/pkgs/development/idris2-modules/with-packages.nix b/pkgs/development/idris2-modules/with-packages.nix
new file mode 100644
index 000000000000..bff2b1e519a6
--- /dev/null
+++ b/pkgs/development/idris2-modules/with-packages.nix
@@ -0,0 +1,18 @@
+{ lib, makeWrapper, symlinkJoin, callPackage, idris2, ... }: packages:
+
+let
+  name = idris2.name;
+  paths = lib.closePropagation packages;
+in symlinkJoin {
+  inherit (idris2) name;
+
+  paths = paths ++ [ idris2 ];
+
+  buildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/idris2 \
+      --prefix IDRIS2_PACKAGE_PATH ':' "$out/${name}"
+  '';
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ba9dd629339..fce35ae27baa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12368,7 +12368,9 @@ with pkgs;
 
   idris = idrisPackages.with-packages [ idrisPackages.base ] ;
 
-  idris2 = callPackage ../development/compilers/idris2 { };
+  idris2Packages = dontRecurseIntoAttrs (callPackage ../development/idris2-modules { });
+
+  idris2 = idris2Packages.with-packages-no-deps idris2Packages.builtins;
 
   inherit (callPackage ../development/tools/database/indradb { })
     indradb-server
