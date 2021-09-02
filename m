From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.flake8-docstrings: init 1.6.0
Date: Thu, 02 Sep 2021 14:26:54 +0000
Message-ID: <136479.patch.e429b4362c22@nixpkgs.nixlore.dev>
In-Reply-To: <136479@nixpkgs.nixlore.dev>
References: <136479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136479/commits/e429b4362c226778b9202cdb6fdcc445730a1e30
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake8-docstrings/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8-docstrings/default.nix

diff --git a/pkgs/development/python-modules/flake8-docstrings/default.nix b/pkgs/development/python-modules/flake8-docstrings/default.nix
new file mode 100644
index 000000000000..63a1630a48e5
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-docstrings/default.nix
@@ -0,0 +1,46 @@
+{ lib, fetchPypi, buildPythonPackage
+, flake8, pydocstyle
+, tox
+}:
+
+buildPythonPackage rec {
+  pname = "flake8-docstrings";
+  version = "1.6.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9fe7c6a306064af8e62a055c2f61e9eb1da55f84bb39caef2b84ce53708ac34b";
+  };
+
+  patchPhase = ''
+    sed -i 's/py27,py35,py36,py37,py38,pypy,pypy3/py3/g' tox.ini
+
+    sed -i 's/\[testenv\]/\[testenv\] \
+    setenv   = \
+    \tPYTHONPATH = {env:PYTHONPATH}{:}{toxinidir} \
+    /g' tox.ini
+  '';
+
+  propagatedBuildInputs = [
+    flake8
+    pydocstyle
+  ];
+
+  checkInputs = [
+    flake8
+    tox
+  ];
+  checkPhase = ''
+    tox
+  '';
+
+  pythonImportsCheck = [ "flake8_docstrings" ];
+
+  meta = with lib; {
+    description = "Extension for flake8 which uses pydocstyle to check docstrings";
+    downloadPage = "https://pypi.org/project/flake8-docstrings/";
+    homepage = "https://gitlab.com/pycqa/flake8-docstrings";
+    license = licenses.mit;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de99651cca6a..7cc05deffcc9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2588,6 +2588,8 @@ in {
 
   flake8-debugger = callPackage ../development/python-modules/flake8-debugger { };
 
+  flake8-docstrings = callPackage ../development/python-modules/flake8-docstrings { };
+
   flake8-future-import = callPackage ../development/python-modules/flake8-future-import { };
 
   flake8-import-order = callPackage ../development/python-modules/flake8-import-order { };
