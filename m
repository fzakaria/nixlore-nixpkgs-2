From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] souffle: 2.0.2 -> 2.1
Date: Wed, 25 Aug 2021 18:37:04 +0000
Message-ID: <135688.patch.2c55a24e3d55@nixpkgs.nixlore.dev>
In-Reply-To: <135688@nixpkgs.nixlore.dev>
References: <135688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135688/commits/2c55a24e3d551c3fa730098b125656c431b74346
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../souffle/bash-completion-dir.patch         | 16 ++++++++++++
 .../development/compilers/souffle/default.nix | 25 +++++++++----------
 pkgs/top-level/all-packages.nix               |  4 +--
 3 files changed, 29 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/compilers/souffle/bash-completion-dir.patch

diff --git a/pkgs/development/compilers/souffle/bash-completion-dir.patch b/pkgs/development/compilers/souffle/bash-completion-dir.patch
new file mode 100644
index 000000000000..5d527f8c1b76
--- /dev/null
+++ b/pkgs/development/compilers/souffle/bash-completion-dir.patch
@@ -0,0 +1,16 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -333,12 +333,7 @@ endif()
+ # Installing bash completion file
+ # --------------------------------------------------
+ find_package (bash-completion)
+-if (BASH_COMPLETION_FOUND)
+-    message(STATUS "Using bash completion dir ${BASH_COMPLETION_COMPLETIONSDIR}")
+-else()
+-    set (BASH_COMPLETION_COMPLETIONSDIR "/etc/bash_completion.d")
+-    message (STATUS "Using fallback bash completion dir ${BASH_COMPLETION_COMPLETIONSDIR}")
+-endif()
++set(BASH_COMPLETION_COMPLETIONSDIR "${CMAKE_INSTALL_PREFIX}/share/bash-completion/completions" CACHE PATH "Location of bash_completion.d")
+ 
+ install(
+     FILES "${CMAKE_SOURCE_DIR}/debian/souffle.bash-completion"
diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
index e57062642ba4..dd8accc1a50c 100644
--- a/pkgs/development/compilers/souffle/default.nix
+++ b/pkgs/development/compilers/souffle/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub
-, perl, ncurses, zlib, sqlite, libffi
-, autoreconfHook, mcpp, bison, flex, doxygen, graphviz
+, bash-completion, perl, ncurses, zlib, sqlite, libffi
+, mcpp, cmake, bison, flex, lsb-release, git, doxygen, graphviz
 , makeWrapper
 }:
 
@@ -10,31 +10,30 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "souffle";
-  version = "2.0.2";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner  = "souffle-lang";
     repo   = "souffle";
     rev    = version;
-    sha256 = "1fa6yssgndrln8qbbw2j7j199glxp63irfrz1c2y424rq82mm2r5";
+    sha256 = "11x3v78kciz8j8p1j0fppzcyl2lbm6ib4svj6a9cwi836p9h3fma";
   };
 
-  nativeBuildInputs = [ autoreconfHook bison flex mcpp doxygen graphviz makeWrapper perl ];
-  buildInputs = [ ncurses zlib sqlite libffi ];
+  nativeBuildInputs = [ bison cmake flex lsb-release git mcpp doxygen graphviz makeWrapper perl ];
+  buildInputs = [ bash-completion ncurses zlib sqlite libffi ];
 
   # these propagated inputs are needed for the compiled Souffle mode to work,
   # since generated compiler code uses them. TODO: maybe write a g++ wrapper
   # that adds these so we can keep the propagated inputs clean?
   propagatedBuildInputs = [ ncurses zlib sqlite libffi ];
 
-  # see 565a8e73e80a1bedbb6cc037209c39d631fc393f and parent commits upstream for
-  # Wno-error fixes
-  patchPhase = ''
-    substituteInPlace ./src/Makefile.am \
-      --replace '-Werror' '-Werror -Wno-error=deprecated -Wno-error=other'
+  patches = [ ./bash-completion-dir.patch ];
 
-    substituteInPlace configure.ac \
-      --replace "m4_esyscmd([git describe --tags --always | tr -d '\n'])" "${version}"
+  # sic: The Soufflé CMakeLists.txt really does contain 'UNKOWN'. When bumping
+  # this package, check that this is still true.
+  prePatch = ''
+    substituteInPlace ./CMakeLists.txt \
+      --replace 'UNKOWN' '${version}'
   '';
 
   postInstall = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afae38acb69b..2dafb00e8918 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12384,9 +12384,7 @@ with pkgs;
 
   solc = callPackage ../development/compilers/solc { };
 
-  souffle = callPackage ../development/compilers/souffle {
-    autoreconfHook = buildPackages.autoreconfHook269;
-  };
+  souffle = callPackage ../development/compilers/souffle { };
 
   spasm-ng = callPackage ../development/compilers/spasm-ng { };
 
