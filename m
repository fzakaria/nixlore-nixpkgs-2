From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] python3Packages.sphinx-book-theme: init at 0.0.39
Date: Thu, 26 Nov 2020 14:06:10 +0000
Message-ID: <105036.patch.f7a54d90b0a3@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/f7a54d90b0a38a26deb90d7dfea53b49fb46940a
X-GitHub-Login: FRidh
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
index 000000000000..3f2bdbfb4999
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-book-theme/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyyaml
+, docutils
+, sphinx
+, click
+, pydata-sphinx-theme
+, beautifulsoup4
+, importlib-resources
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-book-theme";
+  version = "0.0.39";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07f9651233cb8ad4f5bde2b88205597622c6ef57c4d9f8799e93999e7ac4f070";
+  };
+
+  propagatedBuildInputs = [
+    pyyaml
+    docutils
+    sphinx
+    click
+    pydata-sphinx-theme
+    beautifulsoup4
+    importlib-resources
+  ];
+
+  meta = with lib; {
+    description = "Jupyter Book: Create an online book with Jupyter Notebooks";
+    homepage = https://jupyterbook.org/;
+    license = licenses.mit;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00a4b8ccec19..2dba4fdd8f6b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6850,6 +6850,8 @@ in {
 
   sphfile = callPackage ../development/python-modules/sphfile { };
 
+  sphinx-book-theme = callPackage ../development/python-modules/sphinx-book-theme { };
+
   sphinx-comments = callPackage ../development/python-modules/sphinx-comments { };
 
   sphinx-copybutton = callPackage ../development/python-modules/sphinx-copybutton { };
