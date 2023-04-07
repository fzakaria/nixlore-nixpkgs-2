From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: add buildDartApp, for Dart build support
Date: Fri, 07 Apr 2023 16:37:28 +0000
Message-ID: <225182.patch.094800d451ce@nixpkgs.nixlore.dev>
In-Reply-To: <225182@nixpkgs.nixlore.dev>
References: <225182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225182/commits/094800d451ce02756a95bfdc1f62069d5d2fa10d
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: FlafyDev <44374434+FlafyDev@users.noreply.github.com>
---
 pkgs/build-support/dart/default.nix         | 100 ++++++++++++++++++++
 pkgs/build-support/dart/fetchGitPackage.nix |   6 ++
 pkgs/build-support/dart/fetchPackage.nix    |  15 +++
 pkgs/development/compilers/dart/default.nix |   5 +
 4 files changed, 126 insertions(+)
 create mode 100644 pkgs/build-support/dart/default.nix
 create mode 100644 pkgs/build-support/dart/fetchGitPackage.nix
 create mode 100644 pkgs/build-support/dart/fetchPackage.nix

diff --git a/pkgs/build-support/dart/default.nix b/pkgs/build-support/dart/default.nix
new file mode 100644
index 000000000000..67c978ab6e33
--- /dev/null
+++ b/pkgs/build-support/dart/default.nix
@@ -0,0 +1,100 @@
+{ stdenv
+, dart
+, lib
+, fetchzip
+, callPackage
+, tree
+, git
+, makeBinaryWrapper
+}:
+
+/*
+  Build a Dart application.
+
+  Users need to add dependencies listed in the upstream project's
+  pubspec.yaml file to dartDependencies. Use `dart.fetchPackage` and 
+  `dart.fetchGitPackage` for those, defined in ./fetchPackage.nix and ./fetchGitPackage.nix.
+
+  This can **not** be used to build Flutter apps.
+
+  Example:
+  buildDartApp {
+  name = "myapp";
+  entryPoint = "bin/some-entry-point.dart"; # defaults to bin/${name}.dart
+  executableName = "executable-name"; # defaults to ${name}
+  src = ./.;
+  dartDependencies = with dart; [
+      (fetchPackage {
+        name = "my-package";
+        version = "123";
+        sha256 = "sha256-...";
+      })
+  ];
+  }
+*/
+
+args@
+{
+  # dependencies, from `dart.fetchPackage` and `dart.fetchGitPackage`
+  dartDependencies ? [ ]
+  # application entry point, if non-default
+, entryPoint ? "bin/${builtins.replaceStrings ["-"] ["_"] args.name}.dart"
+  # filename of the executable in $out/bin
+, executableName ? args.name
+, ...
+}:
+
+let
+  dependencyLinkCommands = builtins.map
+    (x:
+      if x ? isPub
+      then
+        ''
+          mkdir -p pub-cache/hosted/${x.shortUrl}
+          ln -s ${x} pub-cache/hosted/${x.shortUrl}/${x.name}-${x.version}''
+      else
+        ''
+          CACHE_DIR=pub-cache/git/cache/${x.name}-$(echo -n ${x.url} | sha1sum | cut -d' ' -f 1)
+          mkdir -p $CACHE_DIR/..
+
+          # dart executes git fetch and it would fail because it can't write FETCH_HEAD
+          cp --no-preserve=mode,ownership -r ${x}/.git $CACHE_DIR
+          ls -lah $CACHE_DIR
+          ln -s ${x} pub-cache/git/${x.name}-${x.rev}
+        '')
+    dartDependencies;
+  aotName = ".${executableName}-snapshot.aot";
+in
+
+
+stdenv.mkDerivation (args // {
+  nativeBuildInputs = [ dart git makeBinaryWrapper ];
+  buildInputs = [ dart ];
+  dontStrip = true; # else the dart vm cannot run the exe
+
+  buildPhase = ''
+    # needed because pub will spawn git and that will complain about dubious ownership,
+    # so we mark the paths needed at save, and it saves that to ~/.gitconfig
+    export HOME=$(mktemp -d)
+    mkdir -p pub-cache/git/cache pub-cache/hosted
+
+    ${lib.concatLines dependencyLinkCommands}
+    export PUB_CACHE=$(realpath pub-cache)
+
+    # so pub doesn't complain that the upstream pubspec.lock doesn't match our hashes
+    # (mostly because of git dependencies). The packages the user provides are deterministic anyway.
+    rm pubspec.lock
+
+    dart pub get --offline -v
+    # we do this (compile an AOT, then run on the nixpkgs-provided vm) for other languages,
+    # eg java, too
+    dart compile aot-snapshot ${entryPoint} -o ${aotName}
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv ${aotName} $out/bin
+    makeBinaryWrapper "${dart}/bin/dartaotruntime" $out/bin/${executableName} \
+      --add-flags "$out/bin/${aotName}"
+  '';
+})
diff --git a/pkgs/build-support/dart/fetchGitPackage.nix b/pkgs/build-support/dart/fetchGitPackage.nix
new file mode 100644
index 000000000000..285f7651ca24
--- /dev/null
+++ b/pkgs/build-support/dart/fetchGitPackage.nix
@@ -0,0 +1,6 @@
+{ fetchgit }: args@{ name, ... }:
+
+
+fetchgit (args // {
+  leaveDotGit = true;
+})
diff --git a/pkgs/build-support/dart/fetchPackage.nix b/pkgs/build-support/dart/fetchPackage.nix
new file mode 100644
index 000000000000..c677c7c11ffa
--- /dev/null
+++ b/pkgs/build-support/dart/fetchPackage.nix
@@ -0,0 +1,15 @@
+{ lib, fetchzip }: { pubUrl ? "https://pub.dev", name, version, sha256 ? lib.fakeSha256 }:
+
+let
+  shortUrl = builtins.replaceStrings [ "https://" "http://" ] [ "" "" ] pubUrl;
+in
+fetchzip {
+  inherit sha256;
+  name = "${pubUrl}-${name}-${version}";
+  url = "${pubUrl}/packages/${name}/versions/${version}.tar.gz";
+  stripRoot = false;
+  passthru = {
+    isPub = true;
+    inherit shortUrl name version;
+  };
+}
diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index b0893562c2dd..9e3131871f82 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -6,6 +6,7 @@
 , darwin
 , sources ? import ./sources.nix {inherit fetchurl;}
 , version ? sources.versionUsed
+, callPackage
 }:
 
 assert sources != null && (builtins.isAttrs sources);
@@ -28,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
   libPath = lib.makeLibraryPath [ stdenv.cc.cc ];
   dontStrip = true;
   passthru = {
+    mkDartApp = callPackage ../../../build-support/dart/default.nix {};
+    fetchPackage = callPackage ../../../build-support/dart/fetchPackage.nix;
+    fetchGitPackage = callPackage ../../../build-support/fetchGitPackage.nix;
+
     updateScript = ./update.sh;
     tests = {
       testCreate = runCommand "dart-test-create" { nativeBuildInputs = [ finalAttrs.finalPackage ]; } ''
