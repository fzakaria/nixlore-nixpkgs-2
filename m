From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clasp-common-lisp: disable cmake hook to restore waf build system
Date: Sun, 21 Nov 2021 09:02:15 +0000
Message-ID: <146845.patch.f2b15cb6632c@nixpkgs.nixlore.dev>
In-Reply-To: <146845@nixpkgs.nixlore.dev>
References: <146845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146845/commits/f2b15cb6632c9add3975f2335f675b2cd8bc4b45
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change does not fix clasp build, but at least it makes the error
less confusing.

Before the change:

    cmake flags: ...
    CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
    Specify --help for usage, or press the help button on the CMake GUI.

After the change:

    unhandled condition in --disable-debugger mode, quitting
    ; compilation unit aborted
    ;   caught 1 fatal ERROR condition
    Waf: Leaving directory `/build/source/build/boehm'
    Build failed
---
 pkgs/development/compilers/clasp/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
index 0113a9aebc08..ba4b897d8011 100644
--- a/pkgs/development/compilers/clasp/default.nix
+++ b/pkgs/development/compilers/clasp/default.nix
@@ -86,6 +86,12 @@ stdenv.mkDerivation rec {
   NIX_CXXSTDLIB_COMPILE = " -frtti ";
 
   postPatch = ''
+    # fix "TabError: inconsistent use of tabs and spaces in indentation"
+    # Sources are space-indented with occasional tabs present.
+    sed -i -e 's@^\t@        @g' \
+        wscript \
+        tools-for-build/wscript_utils.py
+
     echo "
       PREFIX = '$out'
     " | sed -e 's/^ *//' > wscript.config
@@ -117,6 +123,9 @@ stdenv.mkDerivation rec {
 
   CLASP_SRC_DONTTOUCH = "true";
 
+  # The build system is waf. Avoid using cmake hook.
+  dontUseCmakeConfigure = true;
+
   meta = {
     description = "A Common Lisp implementation based on LLVM with C++ integration";
     license = lib.licenses.lgpl21Plus ;
