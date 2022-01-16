From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.graph-tool: rename file
Date: Sun, 16 Jan 2022 06:39:27 +0000
Message-ID: <155185.patch.14eddf2a6f71@nixpkgs.nixlore.dev>
In-Reply-To: <155185@nixpkgs.nixlore.dev>
References: <155185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155185/commits/14eddf2a6f7160033b2cdf31a2aa2a94dd09da8e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to use default.nix as is commonly done.
---
 .../python-modules/graph-tool/2.x.x.nix       | 56 -------------------
 .../python-modules/graph-tool/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 57 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/graph-tool/2.x.x.nix
 create mode 100644 pkgs/development/python-modules/graph-tool/default.nix

diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
deleted file mode 100644
index c8725dfd1167..000000000000
--- a/pkgs/development/python-modules/graph-tool/2.x.x.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ fetchurl, python, cairomm, sparsehash, pycairo, autoreconfHook
-, pkg-config, boost, expat, scipy, cgal, gmp, mpfr
-, gobject-introspection, pygobject3, gtk3, matplotlib, ncurses
-, buildPythonPackage
-, lib
-}:
-
-buildPythonPackage rec {
-  pname = "graph-tool";
-  format = "other";
-  version = "2.43";
-
-  src = fetchurl {
-    url = "https://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
-    hash = "sha256-XxvuCUIgz7JIaNsPr0f44v/Sb3fdcJmVhC5NnomNqGw=";
-  };
-
-  configureFlags = [
-    "--with-python-module-path=$(out)/${python.sitePackages}"
-    "--with-boost-libdir=${boost}/lib"
-    "--with-expat=${expat}"
-    "--with-cgal=${cgal}"
-    "--enable-openmp"
-  ];
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ ncurses ];
-
-  propagatedBuildInputs = [
-    boost
-    cgal
-    expat
-    gmp
-    mpfr
-    python
-    scipy
-    # optional
-    sparsehash
-    # drawing
-    cairomm
-    gobject-introspection
-    gtk3
-    pycairo
-    matplotlib
-    pygobject3
-  ];
-
-  enableParallelBuilding = false;
-
-  meta = with lib; {
-    description = "Python module for manipulation and statistical analysis of graphs";
-    homepage    = "https://graph-tool.skewed.de/";
-    license     = licenses.gpl3;
-    maintainers = [ maintainers.joelmo ];
-  };
-}
diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
new file mode 100644
index 000000000000..c8725dfd1167
--- /dev/null
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -0,0 +1,56 @@
+{ fetchurl, python, cairomm, sparsehash, pycairo, autoreconfHook
+, pkg-config, boost, expat, scipy, cgal, gmp, mpfr
+, gobject-introspection, pygobject3, gtk3, matplotlib, ncurses
+, buildPythonPackage
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "graph-tool";
+  format = "other";
+  version = "2.43";
+
+  src = fetchurl {
+    url = "https://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
+    hash = "sha256-XxvuCUIgz7JIaNsPr0f44v/Sb3fdcJmVhC5NnomNqGw=";
+  };
+
+  configureFlags = [
+    "--with-python-module-path=$(out)/${python.sitePackages}"
+    "--with-boost-libdir=${boost}/lib"
+    "--with-expat=${expat}"
+    "--with-cgal=${cgal}"
+    "--enable-openmp"
+  ];
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ ncurses ];
+
+  propagatedBuildInputs = [
+    boost
+    cgal
+    expat
+    gmp
+    mpfr
+    python
+    scipy
+    # optional
+    sparsehash
+    # drawing
+    cairomm
+    gobject-introspection
+    gtk3
+    pycairo
+    matplotlib
+    pygobject3
+  ];
+
+  enableParallelBuilding = false;
+
+  meta = with lib; {
+    description = "Python module for manipulation and statistical analysis of graphs";
+    homepage    = "https://graph-tool.skewed.de/";
+    license     = licenses.gpl3;
+    maintainers = [ maintainers.joelmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27e9482fdfec..7bfe838ab082 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3460,7 +3460,7 @@ in {
 
   graphql-subscription-manager = callPackage ../development/python-modules/graphql-subscription-manager { };
 
-  graph-tool = callPackage ../development/python-modules/graph-tool/2.x.x.nix { };
+  graph-tool = callPackage ../development/python-modules/graph-tool { };
 
   graphtage = callPackage ../development/python-modules/graphtage { };
 
