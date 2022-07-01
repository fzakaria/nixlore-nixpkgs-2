From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python310Packages.sphinx-togglebutton: init at 0.3.1
Date: Fri, 01 Jul 2022 05:28:07 +0000
Message-ID: <179773.patch.4c2ff9c6f52a@nixpkgs.nixlore.dev>
In-Reply-To: <179773@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773/commits/4c2ff9c6f52a1844fcae173bcb2808a5c705927d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-togglebutton/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-togglebutton/default.nix

diff --git a/pkgs/development/python-modules/sphinx-togglebutton/default.nix b/pkgs/development/python-modules/sphinx-togglebutton/default.nix
new file mode 100644
index 000000000000..b524e8a1b852
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-togglebutton/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, wheel
+, sphinx
+, docutils
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-togglebutton";
+  version = "0.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1f13c25c27a8ff40d6fc924d324746c0adb0dedeef40730c8a8b64ff55c6c92c";
+  };
+
+  propagatedBuildInputs = [ wheel sphinx docutils ];
+
+  pythonImportsCheck = [ "sphinx_togglebutton" ];
+
+  meta = with lib; {
+    description = "Toggle page content and collapse admonitions in Sphinx";
+    homepage = "https://github.com/executablebooks/sphinx-togglebutton";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marsam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59c7de561518..3dfbe0144b6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9982,6 +9982,8 @@ in {
 
   sphinx-pytest = callPackage ../development/python-modules/sphinx-pytest { };
 
+  sphinx-togglebutton = callPackage ../development/python-modules/sphinx-togglebutton { };
+
   sphinxcontrib-actdiag = callPackage ../development/python-modules/sphinxcontrib-actdiag { };
 
   sphinxcontrib-apidoc = callPackage ../development/python-modules/sphinxcontrib-apidoc { };
