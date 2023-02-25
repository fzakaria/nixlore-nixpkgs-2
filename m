From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antlr2: remove
Date: Sat, 25 Feb 2023 13:50:39 +0000
Message-ID: <218250.patch.bd9cfc9f6c5b@nixpkgs.nixlore.dev>
In-Reply-To: <218250@nixpkgs.nixlore.dev>
References: <218250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218250/commits/bd9cfc9f6c5bb1e4bd02c52a4b610b1fb5c34bfb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/antlr/2.7.7-fixes.patch     | 26 -------------------
 .../development/tools/parsing/antlr/2.7.7.nix | 26 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/tools/parsing/antlr/2.7.7-fixes.patch
 delete mode 100644 pkgs/development/tools/parsing/antlr/2.7.7.nix

diff --git a/pkgs/development/tools/parsing/antlr/2.7.7-fixes.patch b/pkgs/development/tools/parsing/antlr/2.7.7-fixes.patch
deleted file mode 100644
index a71b7718e3bf..000000000000
--- a/pkgs/development/tools/parsing/antlr/2.7.7-fixes.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/lib/cpp/antlr/CharScanner.hpp b/lib/cpp/antlr/CharScanner.hpp
-index 8a97e97..1835a3e 100644
---- a/lib/cpp/antlr/CharScanner.hpp
-+++ b/lib/cpp/antlr/CharScanner.hpp
-@@ -11,6 +11,8 @@
- #include <antlr/config.hpp>
- 
- #include <map>
-+#include <cstdio>
-+#include <cstring>
- 
- #ifdef HAS_NOT_CCTYPE_H
- #include <ctype.h>
-diff --git a/scripts/config.make.in b/scripts/config.make.in
-index c23dd5c..6057309 100644
---- a/scripts/config.make.in
-+++ b/scripts/config.make.in
-@@ -38,7 +38,7 @@ MAKEOVERRIDES := $(patsubst SUBDIRS=%,,$(MAKEOVERRIDES))
- all clean distclean test install force-target clean-target :: 
- 	@dirs="$(SUBDIRS)" ; \
- 	test -z "$${dirs}" && { \
--		dirs=`/bin/ls` ; \
-+		dirs=`ls` ; \
-   } ; \
- 	for d in . $${dirs} ; do \
- 		case $${d} in \
diff --git a/pkgs/development/tools/parsing/antlr/2.7.7.nix b/pkgs/development/tools/parsing/antlr/2.7.7.nix
deleted file mode 100644
index b7437d70bf80..000000000000
--- a/pkgs/development/tools/parsing/antlr/2.7.7.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchurl, jdk }:
-
-stdenv.mkDerivation rec {
-  pname = "antlr";
-  version = "2.7.7";
-  src = fetchurl {
-    url = "https://www.antlr2.org/download/antlr-${version}.tar.gz";
-    sha256 = "1ffvcwdw73id0dk6pj2mlxjvbg0662qacx4ylayqcxgg381fnfl5";
-  };
-  patches = [ ./2.7.7-fixes.patch ];
-  buildInputs = [ jdk ];
-
-  meta = with lib; {
-    description = "Powerful parser generator";
-    longDescription = ''
-      ANTLR (ANother Tool for Language Recognition) is a powerful parser
-      generator for reading, processing, executing, or translating structured
-      text or binary files. It's widely used to build languages, tools, and
-      frameworks. From a grammar, ANTLR generates a parser that can build and
-      walk parse trees.
-    '';
-    homepage = "https://www.antlr.org/";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38a80f7eff43..53de1472eec7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17120,7 +17120,6 @@ with pkgs;
 
   ansible-lint = with python3.pkgs; toPythonApplication ansible-lint;
 
-  antlr2 = callPackage ../development/tools/parsing/antlr/2.7.7.nix { };
   antlr3_4 = callPackage ../development/tools/parsing/antlr/3.4.nix { };
   antlr3_5 = callPackage ../development/tools/parsing/antlr/3.5.nix { };
   antlr3 = antlr3_5;
