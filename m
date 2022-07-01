From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python310Packages.sphinx-jupyterbook-latex: init at 0.4.6
Date: Fri, 01 Jul 2022 05:28:11 +0000
Message-ID: <179773.patch.f5c3ceaf9190@nixpkgs.nixlore.dev>
In-Reply-To: <179773@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773/commits/f5c3ceaf9190148f20dfc0c73db3f4fb5be5e1ae
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-jupyterbook-latex/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix

diff --git a/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix b/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix
new file mode 100644
index 000000000000..937b6cf5d304
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, sphinx
+, importlib-resources
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-jupyterbook-latex";
+  version = "0.4.6";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "sphinx_jupyterbook_latex";
+    sha256 = "8ff3775b11ab4798e6e8ec983601d7aea4c3b8e8b5d28ca758578ede3a791334";
+  };
+
+  propagatedBuildInputs = [ sphinx ]
+    ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+
+  pythonImportsCheck = [ "sphinx_jupyterbook_latex" ];
+
+  meta = with lib; {
+    description = "Latex specific features for jupyter book";
+    homepage = "https://github.com/executablebooks/sphinx-jupyterbook-latex";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ marsam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f016e6d9c5f3..84689326dd11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9986,6 +9986,8 @@ in {
 
   sphinx-external-toc = callPackage ../development/python-modules/sphinx-external-toc { };
 
+  sphinx-jupyterbook-latex = callPackage ../development/python-modules/sphinx-jupyterbook-latex { };
+
   sphinx-pytest = callPackage ../development/python-modules/sphinx-pytest { };
 
   sphinx-togglebutton = callPackage ../development/python-modules/sphinx-togglebutton { };
