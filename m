From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move KnightOS packages into folder
Date: Thu, 03 Sep 2020 12:37:37 +0000
Message-ID: <97013.patch.abedb5c42f7a@nixpkgs.nixlore.dev>
In-Reply-To: <97013@nixpkgs.nixlore.dev>
References: <97013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97013/commits/abedb5c42f7aea0642bdd7fa56f97bdd43ce3e3b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kcc/default.nix    | 25 -----------------
 pkgs/development/compilers/scas/default.nix   | 26 -----------------
 .../tools/knightos/kcc/default.nix            | 25 +++++++++++++++++
 .../tools/knightos/kimg/default.nix           | 26 +++++++++++++++++
 .../tools/knightos/kpack/default.nix          | 27 ++++++++++++++++++
 .../tools/knightos/mkrom/default.nix          | 27 ++++++++++++++++++
 .../tools/knightos/scas/default.nix           | 26 +++++++++++++++++
 pkgs/development/tools/misc/kimg/default.nix  | 26 -----------------
 pkgs/development/tools/misc/kpack/default.nix | 27 ------------------
 pkgs/development/tools/misc/mkrom/default.nix | 27 ------------------
 pkgs/top-level/all-packages.nix               | 28 +++++++++----------
 11 files changed, 145 insertions(+), 145 deletions(-)
 delete mode 100644 pkgs/development/compilers/kcc/default.nix
 delete mode 100644 pkgs/development/compilers/scas/default.nix
 create mode 100644 pkgs/development/tools/knightos/kcc/default.nix
 create mode 100644 pkgs/development/tools/knightos/kimg/default.nix
 create mode 100644 pkgs/development/tools/knightos/kpack/default.nix
 create mode 100644 pkgs/development/tools/knightos/mkrom/default.nix
 create mode 100644 pkgs/development/tools/knightos/scas/default.nix
 delete mode 100644 pkgs/development/tools/misc/kimg/default.nix
 delete mode 100644 pkgs/development/tools/misc/kpack/default.nix
 delete mode 100644 pkgs/development/tools/misc/mkrom/default.nix

diff --git a/pkgs/development/compilers/kcc/default.nix b/pkgs/development/compilers/kcc/default.nix
deleted file mode 100644
index 49851dd0c074..000000000000
--- a/pkgs/development/compilers/kcc/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, bison, flex, boost }:
-
-stdenv.mkDerivation rec {
-  pname = "kcc";
-
-  version = "4.0.0";
-
-  src = fetchFromGitHub {
-    owner = "KnightOS";
-    repo = "kcc";
-    rev = version;
-    sha256 = "1cd226nqbxq32mppkljavq1kb74jqfqns9r7fskszr42hbygynk4";
-  };
-
-  nativeBuildInputs = [ cmake bison flex ];
-
-  buildInputs = [ boost ];
-
-  meta = with stdenv.lib; {
-    homepage    = "https://knightos.org/";
-    description = "KnightOS C compiler";
-    license     = licenses.gpl2Plus;
-    maintainers = with maintainers; [ siraben ];
-  };
-}
diff --git a/pkgs/development/compilers/scas/default.nix b/pkgs/development/compilers/scas/default.nix
deleted file mode 100644
index e80724c8a4cc..000000000000
--- a/pkgs/development/compilers/scas/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ fetchFromGitHub, stdenv, cmake }:
-
-
-stdenv.mkDerivation rec {
-  pname = "scas";
-  
-  version = "0.4.6";
-  
-  src = fetchFromGitHub {
-    owner = "KnightOS";
-    repo = "scas";
-    rev = version;
-    sha256 = "1c6s9nivbwgv0f8n7j73h54ydgqw5dcpq8l752dfrnqg3kv3nn0h";
-  };
-  
-  nativeBuildInputs = [ cmake ];
-  
-  hardeningDisable = [ "format" ];
-  
-  meta = with stdenv.lib; {
-    homepage    = "https://knightos.org/";
-    description = "Assembler and linker for the Z80.";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ siraben ];
-  };
-}
diff --git a/pkgs/development/tools/knightos/kcc/default.nix b/pkgs/development/tools/knightos/kcc/default.nix
new file mode 100644
index 000000000000..49851dd0c074
--- /dev/null
+++ b/pkgs/development/tools/knightos/kcc/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, cmake, bison, flex, boost }:
+
+stdenv.mkDerivation rec {
+  pname = "kcc";
+
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "KnightOS";
+    repo = "kcc";
+    rev = version;
+    sha256 = "1cd226nqbxq32mppkljavq1kb74jqfqns9r7fskszr42hbygynk4";
+  };
+
+  nativeBuildInputs = [ cmake bison flex ];
+
+  buildInputs = [ boost ];
+
+  meta = with stdenv.lib; {
+    homepage    = "https://knightos.org/";
+    description = "KnightOS C compiler";
+    license     = licenses.gpl2Plus;
+    maintainers = with maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/development/tools/knightos/kimg/default.nix b/pkgs/development/tools/knightos/kimg/default.nix
new file mode 100644
index 000000000000..b6f490e1d9d4
--- /dev/null
+++ b/pkgs/development/tools/knightos/kimg/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, cmake, asciidoc, pkg-config, imagemagick }:
+
+stdenv.mkDerivation rec {
+  pname = "kimg";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "KnightOS";
+    repo = "kimg";
+    rev = version;
+    sha256 = "00gj420m0jvhgm8kkslw8r69nl7r73bxrh6gqs2mx16ymcpkanpk";
+  };
+
+  nativeBuildInputs = [ cmake asciidoc pkg-config ];
+
+  buildInputs = [ imagemagick ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = with stdenv.lib; {
+    homepage    = "https://knightos.org/";
+    description = "Converts image formats supported by ImageMagick to the KnightOS image format";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/development/tools/knightos/kpack/default.nix b/pkgs/development/tools/knightos/kpack/default.nix
new file mode 100644
index 000000000000..96af43e61605
--- /dev/null
+++ b/pkgs/development/tools/knightos/kpack/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, cmake, asciidoc, libxslt, docbook_xsl }:
+
+stdenv.mkDerivation rec {
+  pname = "kpack";
+
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "KnightOS";
+    repo = "kpack";
+    rev = version;
+    sha256 = "0kakfbzdvq5ldv1gdzl473j73c9nfdyx4xzfkriglkrqmksqc329";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ asciidoc libxslt.bin docbook_xsl ];
+
+  hardeningDisable = [ "fortify" ];
+
+  meta = with stdenv.lib; {
+    homepage    = "https://knightos.org/";
+    description = "A tool to create or extract KnightOS packages";
+    license     = licenses.lgpl2Only;
+    maintainers = with maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/development/tools/knightos/mkrom/default.nix b/pkgs/development/tools/knightos/mkrom/default.nix
new file mode 100644
index 000000000000..eec63f75e71c
--- /dev/null
+++ b/pkgs/development/tools/knightos/mkrom/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, cmake, asciidoc }:
+
+stdenv.mkDerivation rec {
+  pname = "mkrom";
+  version = "unstable-2020-06-11";
+
+  src = fetchFromGitHub {
+    owner = "KnightOS";
+    repo = "mkrom";
+    rev = "7a735ecbe09409e74680a9dc1c50dd4db99a409f";
+    sha256 = "18h7a0fb5zb991iy9ljpknmk9qvl9nz3yh1zh5bm399rpxn4nzx3";
+  };
+
+  nativeBuildInputs = [
+    asciidoc
+    cmake
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = with stdenv.lib; {
+    homepage    = "https://knightos.org/";
+    description = "Packages KnightOS distribution files into a ROM";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/development/tools/knightos/scas/default.nix b/pkgs/development/tools/knightos/scas/default.nix
new file mode 100644
index 000000000000..ad21e68eed8c
--- /dev/null
+++ b/pkgs/development/tools/knightos/scas/default.nix
@@ -0,0 +1,26 @@
+{ fetchFromGitHub, stdenv, cmake }:
+
+
+stdenv.mkDerivation rec {
+  pname = "scas";
+
+  version = "0.4.6";
+
+  src = fetchFromGitHub {
+    owner = "KnightOS";
+    repo = "scas";
+    rev = version;
+    sha256 = "1c6s9nivbwgv0f8n7j73h54ydgqw5dcpq8l752dfrnqg3kv3nn0h";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = with stdenv.lib; {
+    homepage    = "https://knightos.org/";
+    description = "Assembler and linker for the Z80.";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/development/tools/misc/kimg/default.nix b/pkgs/development/tools/misc/kimg/default.nix
deleted file mode 100644
index b6f490e1d9d4..000000000000
--- a/pkgs/development/tools/misc/kimg/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, asciidoc, pkg-config, imagemagick }:
-
-stdenv.mkDerivation rec {
-  pname = "kimg";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "KnightOS";
-    repo = "kimg";
-    rev = version;
-    sha256 = "00gj420m0jvhgm8kkslw8r69nl7r73bxrh6gqs2mx16ymcpkanpk";
-  };
-
-  nativeBuildInputs = [ cmake asciidoc pkg-config ];
-
-  buildInputs = [ imagemagick ];
-
-  hardeningDisable = [ "format" ];
-
-  meta = with stdenv.lib; {
-    homepage    = "https://knightos.org/";
-    description = "Converts image formats supported by ImageMagick to the KnightOS image format";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ siraben ];
-  };
-}
diff --git a/pkgs/development/tools/misc/kpack/default.nix b/pkgs/development/tools/misc/kpack/default.nix
deleted file mode 100644
index 96af43e61605..000000000000
--- a/pkgs/development/tools/misc/kpack/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, asciidoc, libxslt, docbook_xsl }:
-
-stdenv.mkDerivation rec {
-  pname = "kpack";
-
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "KnightOS";
-    repo = "kpack";
-    rev = version;
-    sha256 = "0kakfbzdvq5ldv1gdzl473j73c9nfdyx4xzfkriglkrqmksqc329";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ asciidoc libxslt.bin docbook_xsl ];
-
-  hardeningDisable = [ "fortify" ];
-
-  meta = with stdenv.lib; {
-    homepage    = "https://knightos.org/";
-    description = "A tool to create or extract KnightOS packages";
-    license     = licenses.lgpl2Only;
-    maintainers = with maintainers; [ siraben ];
-  };
-}
diff --git a/pkgs/development/tools/misc/mkrom/default.nix b/pkgs/development/tools/misc/mkrom/default.nix
deleted file mode 100644
index eec63f75e71c..000000000000
--- a/pkgs/development/tools/misc/mkrom/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, asciidoc }:
-
-stdenv.mkDerivation rec {
-  pname = "mkrom";
-  version = "unstable-2020-06-11";
-
-  src = fetchFromGitHub {
-    owner = "KnightOS";
-    repo = "mkrom";
-    rev = "7a735ecbe09409e74680a9dc1c50dd4db99a409f";
-    sha256 = "18h7a0fb5zb991iy9ljpknmk9qvl9nz3yh1zh5bm399rpxn4nzx3";
-  };
-
-  nativeBuildInputs = [
-    asciidoc
-    cmake
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  meta = with stdenv.lib; {
-    homepage    = "https://knightos.org/";
-    description = "Packages KnightOS distribution files into a ROM";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ siraben ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dffd32e9bc3a..5bf83245b87f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4904,11 +4904,6 @@ in
 
   kippo = callPackage ../servers/kippo { };
 
-  kimg = callPackage ../development/tools/misc/kimg {
-    asciidoc = asciidoc-full;
-    imagemagick = imagemagick7Big;
-  };
-
   kristall = libsForQt5.callPackage ../applications/networking/browsers/kristall { };
 
   kzipmix = pkgsi686Linux.callPackage ../tools/compression/kzipmix { };
@@ -9271,7 +9266,20 @@ in
 
   jwasm =  callPackage ../development/compilers/jwasm { };
 
-  knightos-kcc = callPackage ../development/compilers/kcc { };
+  knightos-kcc = callPackage ../development/tools/knightos/kcc { };
+
+  knightos-kimg = callPackage ../development/tools/knightos/kimg {
+    asciidoc = asciidoc-full;
+    imagemagick = imagemagick7Big;
+  };
+
+  knightos-kpack = callPackage ../development/tools/knightos/kpack { };
+
+  knightos-mkrom = callPackage ../development/tools/knightos/mkrom {
+    asciidoc = asciidoc-full;
+  };
+
+  knightos-scas = callPackage ../development/tools/knightos/scas { };
 
   kotlin = callPackage ../development/compilers/kotlin { };
 
@@ -9666,8 +9674,6 @@ in
   scala_2_13 = callPackage ../development/compilers/scala/2.13.nix { jre = jre8; };
   scala = scala_2_13;
 
-  scas = callPackage ../development/compilers/scas { };
-
   metal = callPackage ../development/libraries/metal { };
   metals = callPackage ../development/tools/metals { };
   scalafix = callPackage ../development/tools/scalafix { };
@@ -11102,8 +11108,6 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  kpack = callPackage ../development/tools/misc/kpack { };
-
   kustomize = callPackage ../development/tools/kustomize { };
 
   ktlint = callPackage ../development/tools/ktlint { };
@@ -11176,10 +11180,6 @@ in
 
   mkcert = callPackage ../development/tools/misc/mkcert { };
 
-  mkrom = callPackage ../development/tools/misc/mkrom {
-    asciidoc = asciidoc-full;
-  };
-
   mkdocs = callPackage ../development/tools/documentation/mkdocs { };
 
   mockgen = callPackage ../development/tools/mockgen { };
