From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/64] treewide: fix misspellings of "dependencies"
Date: Thu, 12 May 2022 06:17:34 +0000
Message-ID: <172663.patch.b0eb1b108ff0@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/b0eb1b108ff03c872dd680845f6fd4584330c3be
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/beam.section.md                    | 2 +-
 pkgs/applications/office/zim/default.nix                    | 2 +-
 pkgs/build-support/rust/import-cargo-lock.nix               | 2 +-
 pkgs/development/beam-modules/mix-configure-hook.sh         | 2 +-
 pkgs/development/compilers/elm/default.nix                  | 2 +-
 pkgs/development/compilers/llvm/rocm/clang.nix              | 2 +-
 pkgs/development/libraries/ucommon/default.nix              | 2 +-
 .../lisp-modules/quicklisp-to-nix/system-info.lisp          | 2 +-
 pkgs/development/python-modules/pytest-cases/default.nix    | 2 +-
 pkgs/games/tr-patcher/default.nix                           | 2 +-
 pkgs/top-level/aliases.nix                                  | 2 +-
 pkgs/top-level/all-packages.nix                             | 6 +++---
 12 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index f6c74cb01e40..ec40385f5346 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -93,7 +93,7 @@ Practical steps:
 - run `mix2nix > mix_deps.nix` in the upstream repo.
 - pass `mixNixDeps = with pkgs; import ./mix_deps.nix { inherit lib beamPackages; };` as an argument to mixRelease.
 
-If there are git depencencies.
+If there are git dependencies.
 
 - You'll need to fix the version artificially in mix.exs and regenerate the mix.lock with fixed version (on upstream). This will enable you to run `mix2nix > mix_deps.nix`.
 - From the mix_deps.nix file, remove the dependencies that had git versions and pass them as an override to the import function.
diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
index 269bc1931b30..c3b7f8fa33f5 100644
--- a/pkgs/applications/office/zim/default.nix
+++ b/pkgs/applications/office/zim/default.nix
@@ -2,7 +2,7 @@
 
 # TODO: Declare configuration options for the following optional dependencies:
 #  -  File stores: hg, git, bzr
-#  -  Included plugins depenencies: dot, ditaa, dia, any other?
+#  -  Included plugins dependencies: dot, ditaa, dia, any other?
 #  -  pyxdg: Need to make it work first (see setupPyInstallFlags).
 
 python3Packages.buildPythonApplication rec {
diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index e571c01f95c5..10302fbf7a79 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -81,7 +81,7 @@ let
       Please note that the Cargo.lock format where checksums used to be listed
       under [metadata] is not supported.
       If that is the case, running `cargo update` with a recent toolchain will
-      automatically update the format along with the crate's depenendencies.
+      automatically update the format along with the crate's dependencies.
     '';
     fetchurl {
       name = "crate-${pkg.name}-${pkg.version}.tar.gz";
diff --git a/pkgs/development/beam-modules/mix-configure-hook.sh b/pkgs/development/beam-modules/mix-configure-hook.sh
index f8b4f3d159fe..314ee4df9142 100755
--- a/pkgs/development/beam-modules/mix-configure-hook.sh
+++ b/pkgs/development/beam-modules/mix-configure-hook.sh
@@ -1,7 +1,7 @@
 # shellcheck shell=bash
 # this hook will symlink all dependencies found in ERL_LIBS
 # since Elixir 1.12.2 elixir does not look into ERL_LIBS for
-# elixir depencencies anymore, so those have to be symlinked to the _build directory
+# elixir dependencies anymore, so those have to be symlinked to the _build directory
 mkdir -p _build/"$MIX_ENV"/lib
 while read -r -d ':' lib; do
     for dir in "$lib"/*; do
diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index be194039e928..0ccca6e65548 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -111,7 +111,7 @@ let
 in lib.makeScope pkgs.newScope (self: with self; {
   inherit fetchElmDeps nodejs;
 
-  /* Node/NPM based dependecies can be upgraded using script `packages/generate-node-packages.sh`.
+  /* Node/NPM based dependencies can be upgraded using script `packages/generate-node-packages.sh`.
 
       * Packages which rely on `bin-wrap` will fail by default
         and can be patched using `patchBinwrap` function defined in `packages/lib.nix`.
diff --git a/pkgs/development/compilers/llvm/rocm/clang.nix b/pkgs/development/compilers/llvm/rocm/clang.nix
index 2fac661b58a1..c59b0394d5a4 100644
--- a/pkgs/development/compilers/llvm/rocm/clang.nix
+++ b/pkgs/development/compilers/llvm/rocm/clang.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   # Rather than let cmake extract version information from LLVM or
   # clang source control repositories, we generate the wanted
   # `VCSVersion.inc` file ourselves and remove it from the
-  # depencencies of the `clangBasic` target.
+  # dependencies of the `clangBasic` target.
   preConfigure = ''
     sed 's/  ''${version_inc}//' -i lib/Basic/CMakeLists.txt
     sed 's|sys::path::parent_path(BundlerExecutable)|StringRef("${llvm}/bin")|' -i tools/clang-offload-bundler/ClangOffloadBundler.cpp
diff --git a/pkgs/development/libraries/ucommon/default.nix b/pkgs/development/libraries/ucommon/default.nix
index 7306243bca9d..044fd35ce4ee 100644
--- a/pkgs/development/libraries/ucommon/default.nix
+++ b/pkgs/development/libraries/ucommon/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
       --replace 'ifndef UCOMMON_SYSRUNTIME' 'if 0'
   '';
 
-  # ucommon.pc has link time depdendencies on -lssl, -lcrypto, -lz, -lgnutls
+  # ucommon.pc has link time dependencies on -lssl, -lcrypto, -lz, -lgnutls
   propagatedBuildInputs = [ openssl zlib gnutls ];
 
   doCheck = true;
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix/system-info.lisp b/pkgs/development/lisp-modules/quicklisp-to-nix/system-info.lisp
index af8d450272c0..e80afc060294 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix/system-info.lisp
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix/system-info.lisp
@@ -122,7 +122,7 @@ For example, translates (:version :foo \"1.0\") into \"foo\"."
 
 (defvar *track-dependencies* nil
   "When this variable is nil, found-new-dependency will not record
-depdendencies.")
+dependencies.")
 
 (defun parasitic-relationship-p (potential-host potential-parasite)
   "Returns t if potential-host and potential-parasite have a parasitic relationship.
diff --git a/pkgs/development/python-modules/pytest-cases/default.nix b/pkgs/development/python-modules/pytest-cases/default.nix
index 80e31e8effae..51360f771637 100644
--- a/pkgs/development/python-modules/pytest-cases/default.nix
+++ b/pkgs/development/python-modules/pytest-cases/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   # Tests have dependencies (pytest-harvest, pytest-steps) which
   # are not available in Nixpkgs. Most of the packages (decopatch,
-  # makefun, pytest-*) have circular dependecies.
+  # makefun, pytest-*) have circular dependencies.
   doCheck = false;
 
   pythonImportsCheck = [
diff --git a/pkgs/games/tr-patcher/default.nix b/pkgs/games/tr-patcher/default.nix
index 68e3eb608954..d046c1cc61b0 100644
--- a/pkgs/games/tr-patcher/default.nix
+++ b/pkgs/games/tr-patcher/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Allow to update dependancies of the Tamriel-Data mod for morrowind";
+    description = "Allow to update dependencies of the Tamriel-Data mod for morrowind";
     homepage = "https://gitlab.com/bmwinger/tr-patcher";
     license = licenses.gpl3;
     maintainers = [ maintainers.marius851000 ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 38d1e796db41..8a93895b1fee 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -323,7 +323,7 @@ mapAliases ({
   docbook5_xsl = throw "'docbook5_xsl' has been renamed to/replaced by 'docbook_xsl_ns'"; # Converted to throw 2022-02-22
   docbookrx = throw "docbookrx has been removed since it was unmaintained"; # Added 2021-01-12
   docbook_xml_xslt = throw "'docbook_xml_xslt' has been renamed to/replaced by 'docbook_xsl'"; # Converted to throw 2022-02-22
-  doh-proxy = throw "doh-proxy has been removed because upstream abandoned it and its depedencies where removed."; # Added 2022-03-30
+  doh-proxy = throw "doh-proxy has been removed because upstream abandoned it and its dependencies were removed."; # Added 2022-03-30
   docker_compose = throw "'docker_compose' has been renamed to/replaced by 'docker-compose'"; # Converted to throw 2022-02-22
   dolphinEmu = dolphin-emu; # Added 2021-11-10
   dolphinEmuMaster = dolphin-emu-beta; # Added 2021-11-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9378c09b617..70dd23a5118d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26266,7 +26266,7 @@ with pkgs;
         sphinx = false;
         doxygen = false;
         # Doesn't make it reference python eventually, but makes reverse
-        # depdendencies require python to use cmake files of GR.
+        # dependencies require python to use cmake files of GR.
         gr-ctrlport = false;
       };
     };
@@ -26298,7 +26298,7 @@ with pkgs;
         sphinx = false;
         doxygen = false;
         # Doesn't make it reference python eventually, but makes reverse
-        # depdendencies require python to use cmake files of GR.
+        # dependencies require python to use cmake files of GR.
         gr-ctrlport = false;
       };
     };
@@ -26328,7 +26328,7 @@ with pkgs;
         sphinx = false;
         doxygen = false;
         # Doesn't make it reference python eventually, but makes reverse
-        # depdendencies require python to use cmake files of GR.
+        # dependencies require python to use cmake files of GR.
         gr-ctrlport = false;
       };
     };
