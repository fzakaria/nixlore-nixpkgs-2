From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages: sphinxcontrib_plantuml -> sphinxcontrib-plantuml
Date: Mon, 02 Aug 2021 14:29:07 +0000
Message-ID: <132421.patch.503f72bfa6cb@nixpkgs.nixlore.dev>
In-Reply-To: <132421@nixpkgs.nixlore.dev>
References: <132421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132421/commits/503f72bfa6cb3426a6646e554142a624ff4c26ee
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-plantuml/default.nix        | 28 +++++++++++++++++++
 .../sphinxcontrib_plantuml/default.nix        | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 30 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix
 delete mode 100644 pkgs/development/python-modules/sphinxcontrib_plantuml/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix b/pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix
new file mode 100644
index 000000000000..490b2d25a229
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sphinx
+, plantuml
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-plantuml";
+  version = "0.21";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "53e1808dc2b1f3ec20c177fa3fa6d438d75ef572a25a489e330bb01130508d87";
+  };
+
+  # No tests included.
+  doCheck = false;
+
+  propagatedBuildInputs = [ sphinx plantuml ];
+
+  meta = with lib; {
+    description = "Provides a Sphinx domain for embedding UML diagram with PlantUML";
+    homepage = "https://github.com/sphinx-contrib/plantuml/";
+    maintainers = with maintainers; [ ];
+    license = with licenses; [ bsd2 ];
+  };
+}
diff --git a/pkgs/development/python-modules/sphinxcontrib_plantuml/default.nix b/pkgs/development/python-modules/sphinxcontrib_plantuml/default.nix
deleted file mode 100644
index 473a625ae63e..000000000000
--- a/pkgs/development/python-modules/sphinxcontrib_plantuml/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, sphinx
-, plantuml
-}:
-
-buildPythonPackage rec {
-  pname = "sphinxcontrib-plantuml";
-  version = "0.21";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "53e1808dc2b1f3ec20c177fa3fa6d438d75ef572a25a489e330bb01130508d87";
-  };
-
-  # No tests included.
-  doCheck = false;
-
-  propagatedBuildInputs = [ sphinx plantuml ];
-
-  meta = with lib; {
-    description = "Provides a Sphinx domain for embedding UML diagram with PlantUML";
-    homepage = "https://github.com/sphinx-contrib/plantuml/";
-    license = with licenses; [ bsd2 ];
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 828410800701..ba92d25afc7f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -73,6 +73,7 @@ mapAliases ({
   setuptools_scm = setuptools-scm; # added 2021-06-03
   smart_open = smart-open; # added 2021-03-14
   smmap2 = throw "smmap2 has been deprecated, use smmap instead."; # added 2020-03-14
+  sphinxcontrib_plantuml = sphinxcontrib-plantuml;
   topydo = throw "python3Packages.topydo was moved to topydo"; # 2017-09-22
   tvnamer = throw "python3Packages.tvnamer was moved to tvnamer"; # 2021-07-05
   websocket_client = websocket-client;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a0a9fe14601..ff292debd202 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8256,7 +8256,7 @@ in {
 
   sphinxcontrib-openapi = callPackage ../development/python-modules/sphinxcontrib-openapi { };
 
-  sphinxcontrib_plantuml = callPackage ../development/python-modules/sphinxcontrib_plantuml {
+  sphinxcontrib-plantuml = callPackage ../development/python-modules/sphinxcontrib-plantuml {
     inherit (pkgs) plantuml;
   };
 
