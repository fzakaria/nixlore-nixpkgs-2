From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] qutebrowser: enable cross compilation
Date: Fri, 05 May 2023 19:10:39 +0000
Message-ID: <230171.patch.aee65e34bda7@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/aee65e34bda760ee1a6b80d1c49a87f1e4b074ef
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit successfully cross compiles qutebrowser and all its
dependencies (pyqt, qt-5, wayland, etc).
---
 .../networking/browsers/qutebrowser/default.nix     | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index b6e06da9876d..1767fac529c7 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -14,6 +14,7 @@
 , wrapGAppsHook ? null
 , enableWideVine ? false
 , widevine-cdm
+, buildPackages
 }: let
   isQt6 = mkDerivationWith == null;
 
@@ -78,14 +79,20 @@ buildPythonApplication {
     wrapQtAppsHook wrapGAppsHook asciidoc
     docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
   ]
-    ++ lib.optional isQt6 python3Packages.pygments;
+    ++ lib.optional isQt6 python3Packages.pygments
+    ++ lib.optional stdenv.isLinux (lib.getDev qtwayland);  # for qtwaylandscanner
 
   propagatedBuildInputs = with python3Packages; ([
     pyyaml backendPackage jinja2 pygments
     # scripts and userscripts libs
     tldextract beautifulsoup4
-    readability-lxml pykeepass stem
+    readability-lxml
+  ] ++ lib.optionals (!pykeepass.meta.broken) [
+    pykeepass
+  ] ++ [
+    stem
     pynacl
+  ] ++ lib.optionals (!adblock.meta.broken) [
     # extensive ad blocking
     adblock
   ]
@@ -116,7 +123,7 @@ buildPythonApplication {
     runHook preInstall
 
     make -f misc/Makefile \
-      PYTHON=${python3}/bin/python3 \
+      PYTHON=${buildPackages.python3}/bin/python3 \
       PREFIX=. \
       DESTDIR="$out" \
       DATAROOTDIR=/share \
