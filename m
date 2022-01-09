From: "David Wilemski" <david@wilemski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dictdiffer: init at 0.9.0
Date: Sun, 09 Jan 2022 03:40:53 +0000
Message-ID: <154099.patch.c8e1167333e2@nixpkgs.nixlore.dev>
In-Reply-To: <154099@nixpkgs.nixlore.dev>
References: <154099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154099/commits/c8e1167333e270053a2c7a93b4b836b444040180
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dictdiffer/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/dictdiffer/default.nix

diff --git a/pkgs/development/python-modules/dictdiffer/default.nix b/pkgs/development/python-modules/dictdiffer/default.nix
new file mode 100644
index 000000000000..c78f4b9f6c34
--- /dev/null
+++ b/pkgs/development/python-modules/dictdiffer/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, pytest-cov
+, pytest-isort
+, setuptools-scm
+}:
+
+buildPythonPackage {
+  pname = "dictdiffer";
+  version = "0.9.0";
+
+  src = fetchPypi {
+    pname = "dictdiffer";
+    version = "0.9.0";
+    sha256 = "sha256-F7rPX7/mE8zxttUSvXZuayH7eYgioTOqhgmLismZdXg=";
+  };
+
+
+  # dictdiffer requires pytest-py{code|doc}style package to be installed, skipping doesn't
+  # affect correctness of built package.
+  # We shouldn't need pytest-runner to build or install the package given that
+  # we are using pytestCheckHook
+  postPatch = ''
+    sed -e "s/--pycodestyle//" -i pytest.ini
+    sed -e "s/--pydocstyle//" -i pytest.ini
+    sed -e "/pytest-runner/d" -i setup.py
+  '';
+
+  buildInputs = [ setuptools-scm ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-cov
+    pytest-isort
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/inveniosoftware/dictdiffer";
+    description = "A helper module that helps you to diff and patch dictionaries";
+    license = licenses.mit;
+    maintainers = with maintainers; [ davidwilemski ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24a0dcb52fc3..21ea8480e70f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2122,6 +2122,8 @@ in {
 
   dict2xml = callPackage ../development/python-modules/dict2xml { };
 
+  dictdiffer = callPackage ../development/python-modules/dictdiffer { };
+
   dictionaries = callPackage ../development/python-modules/dictionaries { };
 
   dictpath = callPackage ../development/python-modules/dictpath { };
