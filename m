From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pandoc-xnos: init at 2.5.0
Date: Thu, 24 Mar 2022 09:59:23 +0000
Message-ID: <165589.patch.d0f3b291505d@nixpkgs.nixlore.dev>
In-Reply-To: <165589@nixpkgs.nixlore.dev>
References: <165589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165589/commits/d0f3b291505d1107ef0a8ab4363edf0b0ccaceb7
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandoc-xnos/default.nix    | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/pandoc-xnos/default.nix

diff --git a/pkgs/development/python-modules/pandoc-xnos/default.nix b/pkgs/development/python-modules/pandoc-xnos/default.nix
new file mode 100644
index 000000000000..0bd5bc944b46
--- /dev/null
+++ b/pkgs/development/python-modules/pandoc-xnos/default.nix
@@ -0,0 +1,24 @@
+{ lib, pythonPackages }:
+
+with pythonPackages;
+
+buildPythonPackage rec {
+  pname = "pandoc-xnos";
+  version = "2.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-fBhzjImeTs7Fc9xlZavY1DKB/IlNQbgnQ9Ud893iUK4=";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [ pandocfilters psutil ];
+
+  meta = with lib; {
+    description = "Library for the pandoc-fignos/eqnos/tablenos/secnos Python Pandoc filters";
+    homepage = "https://github.com/tomduck/pandoc-xnos";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ loicreynier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 720f463312ff..a60c928239a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5888,6 +5888,8 @@ in {
 
   pandocfilters = callPackage ../development/python-modules/pandocfilters { };
 
+  pandoc-xnos = callPackage ../development/python-modules/pandoc-xnos { };
+
   panel = callPackage ../development/python-modules/panel { };
 
   panflute = callPackage ../development/python-modules/panflute { };
