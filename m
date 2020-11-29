From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoc: add minimal variant for Python 3
Date: Sun, 29 Nov 2020 22:27:03 +0000
Message-ID: <105405.patch.47fc343e4105@nixpkgs.nixlore.dev>
In-Reply-To: <105405@nixpkgs.nixlore.dev>
References: <105405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105405/commits/47fc343e4105c16f4391489e6351714e4ffcde80
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/asciidoc/minimal.nix | 52 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             | 16 +++----
 2 files changed, 58 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/tools/typesetting/asciidoc/minimal.nix

diff --git a/pkgs/tools/typesetting/asciidoc/minimal.nix b/pkgs/tools/typesetting/asciidoc/minimal.nix
new file mode 100644
index 000000000000..616b9969934c
--- /dev/null
+++ b/pkgs/tools/typesetting/asciidoc/minimal.nix
@@ -0,0 +1,52 @@
+{ fetchFromGitHub
+, stdenv
+, python
+, autoreconfHook
+
+, libxml2
+, libxslt
+, docbook_xml_dtd_45
+, docbook_xsl_ns
+, docbook_xsl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "asciidoc";
+  version = "9.0.3";
+
+  src = fetchFromGitHub {
+    owner = "asciidoc";
+    repo = "asciidoc-py3";
+    rev = version;
+    sha256 = "129wm790b7c86clwwcqjy2ri72lwq8fyxkxw4dfj9a2r50xhlfri";
+  };
+
+  nativeBuildInputs = [ python autoreconfHook libxml2 libxslt docbook_xml_dtd_45 docbook_xsl_ns docbook_xsl ];
+
+  preBuild = ''
+    patchShebangs asciidoc.py
+  '';
+
+  postInstall = ''
+    patchShebangs $out/bin/a2x.py
+    patchShebangs $out/bin/asciidoc.py
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Text-based document generation system";
+    longDescription = ''
+      AsciiDoc is a text document format for writing notes, documentation,
+      articles, books, ebooks, slideshows, web pages, man pages and blogs.
+      AsciiDoc files can be translated to many formats including HTML, PDF,
+      EPUB, man page.
+
+      AsciiDoc is highly configurable: both the AsciiDoc source file syntax and
+      the backend output markups (which can be almost any type of SGML/XML
+      markup) can be customized and extended by the user.
+    '';
+    homepage = "http://www.methods.co.nz/asciidoc/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d97b6d880076..7cbb220c2477 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2664,22 +2664,18 @@ in
 
   arpoison = callPackage ../tools/networking/arpoison { };
 
-  asciidoc = callPackage ../tools/typesetting/asciidoc {
-    inherit (python2Packages) matplotlib numpy aafigure recursivePthLoader;
-    w3m = w3m-batch;
-    enableStandardFeatures = false;
+  asciidoc = callPackage ../tools/typesetting/asciidoc/minimal.nix {
+    python = python3;
   };
 
-  asciidoc-full = appendToName "full" (asciidoc.override {
-    inherit (python2Packages) pygments;
+  asciidoc-full = appendToName "full" (callPackage ../tools/typesetting/asciidoc {
+    inherit (python2Packages) pygments matplotlib numpy aafigure recursivePthLoader;
+    w3m = w3m-batch;
     texlive = texlive.combine { inherit (texlive) scheme-minimal dvipng; };
     enableStandardFeatures = true;
   });
 
-  asciidoc-full-with-plugins = appendToName "full-with-plugins" (asciidoc.override {
-    inherit (python2Packages) pygments;
-    texlive = texlive.combine { inherit (texlive) scheme-minimal dvipng; };
-    enableStandardFeatures = true;
+  asciidoc-full-with-plugins = appendToName "with-plugins" (asciidoc-full.override {
     enableExtraPlugins = true;
   });
 
