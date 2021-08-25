From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] souffle: Work around dependencies on git and lsb_release
Date: Wed, 25 Aug 2021 18:37:05 +0000
Message-ID: <135688.patch.b128655c6285@nixpkgs.nixlore.dev>
In-Reply-To: <135688@nixpkgs.nixlore.dev>
References: <135688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135688/commits/b128655c62851a1df7da43738a36a6a62a44dab4
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP: The build does not work with these changes.
---
 .../development/compilers/souffle/default.nix | 14 +++++++-----
 .../compilers/souffle/lsb-release.patch       | 22 +++++++++++++++++++
 2 files changed, 31 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/compilers/souffle/lsb-release.patch

diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
index dd8accc1a50c..90216c05549d 100644
--- a/pkgs/development/compilers/souffle/default.nix
+++ b/pkgs/development/compilers/souffle/default.nix
@@ -1,12 +1,16 @@
 { lib, stdenv, fetchFromGitHub
 , bash-completion, perl, ncurses, zlib, sqlite, libffi
-, mcpp, cmake, bison, flex, lsb-release, git, doxygen, graphviz
-, makeWrapper
+, mcpp, cmake, bison, flex, doxygen, graphviz
+, makeWrapper, writeShellScript
 }:
 
 
 let
   toolsPath = lib.makeBinPath [ mcpp ];
+  # The build system of Soufflé 2.1 requires git on the $PATH, but will without
+  # it as long as it exists with a non-zero code. This should be unnecessary in
+  # the next release, see SOUFFLE_GIT in CMakeLists.txt.
+  git = writeShellScript "git" "exit 1";
 in
 stdenv.mkDerivation rec {
   pname = "souffle";
@@ -19,7 +23,7 @@ stdenv.mkDerivation rec {
     sha256 = "11x3v78kciz8j8p1j0fppzcyl2lbm6ib4svj6a9cwi836p9h3fma";
   };
 
-  nativeBuildInputs = [ bison cmake flex lsb-release git mcpp doxygen graphviz makeWrapper perl ];
+  nativeBuildInputs = [ bison cmake flex git mcpp doxygen graphviz makeWrapper perl ];
   buildInputs = [ bash-completion ncurses zlib sqlite libffi ];
 
   # these propagated inputs are needed for the compiled Souffle mode to work,
@@ -27,11 +31,11 @@ stdenv.mkDerivation rec {
   # that adds these so we can keep the propagated inputs clean?
   propagatedBuildInputs = [ ncurses zlib sqlite libffi ];
 
-  patches = [ ./bash-completion-dir.patch ];
+  patches = [ ./bash-completion-dir.patch ./lsb-release.patch ];
 
   # sic: The Soufflé CMakeLists.txt really does contain 'UNKOWN'. When bumping
   # this package, check that this is still true.
-  prePatch = ''
+  postPatch = ''
     substituteInPlace ./CMakeLists.txt \
       --replace 'UNKOWN' '${version}'
   '';
diff --git a/pkgs/development/compilers/souffle/lsb-release.patch b/pkgs/development/compilers/souffle/lsb-release.patch
new file mode 100644
index 000000000000..7a00a7babdf2
--- /dev/null
+++ b/pkgs/development/compilers/souffle/lsb-release.patch
@@ -0,0 +1,22 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -327,18 +327,7 @@ install(
+ # --------------------------------------------------
+ 
+ function(get_linux_lsb_release_information)
+-    find_program(LSB_RELEASE_EXEC lsb_release)
+-    if(NOT LSB_RELEASE_EXEC)
+-        message(FATAL_ERROR "Could not detect lsb_release executable, can not gather required information")
+-    endif()
+-
+-    execute_process(COMMAND "${LSB_RELEASE_EXEC}" --short --id OUTPUT_VARIABLE LSB_RELEASE_ID_SHORT OUTPUT_STRIP_TRAILING_WHITESPACE)
+-    execute_process(COMMAND "${LSB_RELEASE_EXEC}" --short --release OUTPUT_VARIABLE LSB_RELEASE_VERSION_SHORT OUTPUT_STRIP_TRAILING_WHITESPACE)
+-    execute_process(COMMAND "${LSB_RELEASE_EXEC}" --short --codename OUTPUT_VARIABLE LSB_RELEASE_CODENAME_SHORT OUTPUT_STRIP_TRAILING_WHITESPACE)
+-
+-    set(LSB_RELEASE_ID_SHORT "${LSB_RELEASE_ID_SHORT}" PARENT_SCOPE)
+-    set(LSB_RELEASE_VERSION_SHORT "${LSB_RELEASE_VERSION_SHORT}" PARENT_SCOPE)
+-    set(LSB_RELEASE_CODENAME_SHORT "${LSB_RELEASE_CODENAME_SHORT}" PARENT_SCOPE)
++    set(LSB_RELEASE_ID_SHORT "NixOS" PARENT_SCOPE)
+ endfunction()
+ 
+ # --------------------------------------------------
