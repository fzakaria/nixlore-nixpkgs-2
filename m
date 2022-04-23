From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_python: 3.5.0 -> unstable-2022-04-18
Date: Sat, 23 Apr 2022 14:38:54 +0000
Message-ID: <169954.patch.1f083b9f45a2@nixpkgs.nixlore.dev>
In-Reply-To: <169954@nixpkgs.nixlore.dev>
References: <169954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169954/commits/1f083b9f45a2b42c762f9819e6ae278719adfdcf
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apache-modules/mod_python/default.nix     | 28 ++++++++++---------
 .../apache-modules/mod_python/install.patch   | 12 --------
 2 files changed, 15 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/servers/http/apache-modules/mod_python/install.patch

diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
index 1b8ef94fae95..441617fa3b3d 100644
--- a/pkgs/servers/http/apache-modules/mod_python/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_python/default.nix
@@ -1,31 +1,33 @@
-{ lib, stdenv, fetchurl, apacheHttpd, python2, libintl }:
+{ lib, stdenv, fetchFromGitHub, apacheHttpd, python3, libintl }:
 
 stdenv.mkDerivation rec {
   pname = "mod_python";
-  version = "3.5.0";
+  version = "unstable-2022-04-18";
 
-  src = fetchurl {
-    url = "http://dist.modpython.org/dist/${pname}-${version}.tgz";
-    sha256 = "146apll3yfqk05s8fkf4acmxzqncl08bgn4rv0c1rd4qxmc91w0f";
+  src = fetchFromGitHub {
+    owner = "grisha";
+    repo = "mod_python";
+    rev = "8fded887b664a5c57b6b015fbd82ef7ca9c31021";
+    hash = "sha256-IFSWZoVqTwNaW9qh78uojy5GFG4mn4vfgG5OKN+1bjw=";
   };
 
-  patches = [ ./install.patch ];
-
   postPatch = ''
     substituteInPlace dist/version.sh \
-        --replace 'GIT=`git describe --always`' "" \
-        --replace '-$GIT' ""
+        --replace '$GIT' ""
   '';
 
-  installFlags = [ "LIBEXECDIR=${placeholder "out"}/modules" ];
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+  ];
 
-  preInstall = ''
-    mkdir -p $out/modules $out/bin
+  postInstall = ''
+    mv $out/nix/store/*/* $out/
+    rm -rf $out/nix
   '';
 
   passthru = { inherit apacheHttpd; };
 
-  buildInputs = [ apacheHttpd python2 ]
+  buildInputs = [ apacheHttpd python3 ]
     ++ lib.optional stdenv.isDarwin libintl;
 
   meta = {
diff --git a/pkgs/servers/http/apache-modules/mod_python/install.patch b/pkgs/servers/http/apache-modules/mod_python/install.patch
deleted file mode 100644
index 29667e11ed8e..000000000000
--- a/pkgs/servers/http/apache-modules/mod_python/install.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru -x '*~' mod_python-3.5.0-orig/dist/Makefile.in mod_python-3.5.0/dist/Makefile.in
---- mod_python-3.5.0-orig/dist/Makefile.in	2013-11-12 04:21:34.000000000 +0100
-+++ mod_python-3.5.0/dist/Makefile.in	2014-11-07 11:28:24.466377733 +0100
-@@ -34,7 +34,7 @@
- install_py_lib: mod_python src
- 	@cd src; $(MAKE) psp_parser.c
- 	if test -z "$(DESTDIR)" ; then \
--		$(PYTHON_BIN) setup.py install --optimize 2 --force ; \
-+		$(PYTHON_BIN) setup.py install --optimize 2 --force --prefix $(out) ; \
- 	else \
- 		$(PYTHON_BIN) setup.py install --optimize 2 --force --root $(DESTDIR) ; \
- 	fi
