From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python310Packages.sphinx-book-theme: init at 0.3.2
Date: Fri, 01 Jul 2022 05:28:15 +0000
Message-ID: <179773.patch.2c4c660dc6b0@nixpkgs.nixlore.dev>
In-Reply-To: <179773@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773/commits/2c4c660dc6b0f0cf65113d3e7d07b99f03ba5469
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-book-theme/default.nix             | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-book-theme/default.nix

diff --git a/pkgs/development/python-modules/sphinx-book-theme/default.nix b/pkgs/development/python-modules/sphinx-book-theme/default.nix
new file mode 100644
index 000000000000..78f3e2b12f4c
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-book-theme/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, sphinx
+, pydata-sphinx-theme
+, pyyaml
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-book-theme";
+  version = "0.3.2";
+
+  format = "wheel";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit version format;
+    dist = "py3";
+    python = "py3";
+    pname = "sphinx_book_theme";
+    sha256 = "4aed92f2ed9d27e002eac5dce1daa8eca42dd9e6464811533c569ee156a6f67d";
+  };
+
+  propagatedBuildInputs = [
+    sphinx
+    pydata-sphinx-theme
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "sphinx_book_theme" ];
+
+  meta = with lib; {
+    description = "A clean book theme for scientific explanations and documentation with Sphinx";
+    homepage = "https://github.com/executablebooks/sphinx-book-theme";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ marsam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81a5223d2ce2..a2cf8c070ca5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9984,6 +9984,8 @@ in {
 
   sphinx-better-theme = callPackage ../development/python-modules/sphinx-better-theme { };
 
+  sphinx-book-theme = callPackage ../development/python-modules/sphinx-book-theme { };
+
   sphinx-comments = callPackage ../development/python-modules/sphinx-comments { };
 
   sphinx-design = callPackage ../development/python-modules/sphinx-design { };
