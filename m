From: "harvidsen" <hakon.arvidsen@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.databricks-connect: init at 0.15.3
Date: Mon, 02 May 2022 07:59:20 +0000
Message-ID: <171209.patch.ac6ad38b867d@nixpkgs.nixlore.dev>
In-Reply-To: <171209@nixpkgs.nixlore.dev>
References: <171209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171209/commits/ac6ad38b867d5adca49a72882f918147fb6f49b1
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../great_expectations/default.nix            | 144 ++++++++++++++++++
 .../fix_jinja_contextfilter.patch             |  15 ++
 ...relax_dependency_version_constraints.patch |  27 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 188 insertions(+)
 create mode 100644 pkgs/development/python-modules/great_expectations/default.nix
 create mode 100644 pkgs/development/python-modules/great_expectations/fix_jinja_contextfilter.patch
 create mode 100644 pkgs/development/python-modules/great_expectations/relax_dependency_version_constraints.patch

diff --git a/pkgs/development/python-modules/great_expectations/default.nix b/pkgs/development/python-modules/great_expectations/default.nix
new file mode 100644
index 000000000000..832a7e0bc7fe
--- /dev/null
+++ b/pkgs/development/python-modules/great_expectations/default.nix
@@ -0,0 +1,144 @@
+{ lib
+, python
+, buildPythonPackage
+, fetchPypi
+, fetchFromGitHub
+, click
+, pandas
+, termcolor
+, colorama
+, tzlocal
+, jsonschema
+, ipywidgets
+, typing-extensions
+, ruamel-yaml
+, jsonpatch
+, cryptography
+, altair
+, tqdm
+, jinja2
+, importlib-metadata
+, pyparsing
+, scipy
+, nbformat
+, notebook
+, ipython
+, mistune
+, numpy
+, packaging
+, python-dateutil
+, pytz
+, requests
+, urllib3
+, pytest  # Test dependencies
+, pytest-benchmark
+, sqlalchemy
+, pyspark
+, freezegun
+, boto3
+, moto
+, requirements-parser
+, glibcLocales
+, black
+, isort
+, pyfakefs
+, snapshottest
+, nbconvert
+, flake8
+, pre-commit
+, pytest-cov
+, pytest-order
+, pyupgrade
+, pyarrow
+}:
+
+buildPythonPackage rec {
+  pname = "great_expectations";
+  version = "0.15.3";
+  # assets directory uset in tests not included in PyPi files
+  # so tests only pass when using github as src
+  src = fetchFromGitHub {
+    owner = "great-expectations";
+    repo = "great_expectations";
+    rev = version;
+    sha256 = "sha256-6WU/PKR32OlzxjqqOl71q9AHyBtAEUJMIz3SCDt0stI=";
+  };
+  propagatedBuildInputs = [
+    altair
+    click
+    colorama
+    cryptography
+    importlib-metadata
+    ipython
+    jinja2
+    jsonpatch
+    jsonschema
+    mistune
+    nbformat
+    notebook
+    numpy
+    packaging
+    pandas
+    pyparsing
+    python-dateutil
+    pytz
+    requests
+    ruamel-yaml
+    scipy
+    termcolor
+    tqdm
+    typing-extensions
+    tzlocal
+    urllib3
+  ];
+
+  checkInputs = [
+    pytest
+    pytest-benchmark
+    sqlalchemy
+    pyspark
+    freezegun
+    boto3
+    moto
+    requirements-parser
+    black
+    glibcLocales
+    isort
+    ipywidgets
+    pyfakefs
+    snapshottest
+    nbconvert
+    flake8
+    pre-commit
+    pytest-cov
+    pytest-order
+    pyupgrade
+    pyarrow
+  ];
+
+  # Skipping some tests:
+  # execution_engine/test_sqlalchemy_execution_engine_splitting.py requires mock-alchemy python library
+  # cli/v012 fails, but v012 is old
+  # integration/usage_statistics/* mostly require internet access
+  checkPhase = ''
+    export LC_ALL="en_US.UTF-8"
+    runHook preCheck
+    ${python.interpreter} -m pytest -x \
+      --ignore ./tests/execution_engine/test_sqlalchemy_execution_engine_splitting.py \
+      --ignore ./tests/cli/v012 \
+      --ignore ./tests/integration/usage_statistics
+    runHook postCheck
+  '';
+
+  patches = [
+    ./relax_dependency_version_constraints.patch
+    ./fix_jinja_contextfilter.patch # work around contextfilter renaming
+  ];
+
+  meta = with lib; {
+    description = "Always know what to expect from your data";
+    homepage = https://github.com/great-expectations/great_expectations;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ harvidsen ];
+  };
+}
diff --git a/pkgs/development/python-modules/great_expectations/fix_jinja_contextfilter.patch b/pkgs/development/python-modules/great_expectations/fix_jinja_contextfilter.patch
new file mode 100644
index 000000000000..1defcc18cfcf
--- /dev/null
+++ b/pkgs/development/python-modules/great_expectations/fix_jinja_contextfilter.patch
@@ -0,0 +1,15 @@
+diff --git a/great_expectations/render/view/view.py b/great_expectations/render/view/view.py
+index 2b8e08c04..dfd5474d1 100644
+--- a/great_expectations/render/view/view.py
++++ b/great_expectations/render/view/view.py
+@@ -11,9 +11,9 @@ from jinja2 import (
+     Environment,
+     FileSystemLoader,
+     PackageLoader,
+-    contextfilter,
+     select_autoescape,
+ )
++from jinja2 import pass_context as contextfilter
+ 
+ from great_expectations import __version__ as ge_version
+ from great_expectations.render.types import (
diff --git a/pkgs/development/python-modules/great_expectations/relax_dependency_version_constraints.patch b/pkgs/development/python-modules/great_expectations/relax_dependency_version_constraints.patch
new file mode 100644
index 000000000000..136fba2521be
--- /dev/null
+++ b/pkgs/development/python-modules/great_expectations/relax_dependency_version_constraints.patch
@@ -0,0 +1,27 @@
+diff --git a/requirements.txt b/requirements.txt
+index c823bc919..b5bd22437 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -4,7 +4,7 @@ colorama>=0.4.3
+ cryptography>=3.2,<37.0.0
+ importlib-metadata>=1.7.0 # (included in Python 3.8 by default.)
+ Ipython>=7.16.3
+-jinja2>=2.10,<3.1.0 # contextfilter has been renamed
++jinja2>=2.10,<=3.1.1 # contextfilter has been renamed
+ jsonpatch>=1.22
+ jsonschema>=2.5.1
+ mistune>=0.8.4
+@@ -13,11 +13,11 @@ notebook>=6.4.10
+ numpy>=1.14.1
+ packaging
+ pandas>=0.23.0
+-pyparsing>=2.4,<3
++pyparsing>=2.4,<3.1
+ python-dateutil>=2.8.1
+ pytz>=2021.3
+ requests>=2.20
+-ruamel.yaml>=0.16,<0.17.18
++ruamel.yaml>=0.16,<=0.17.21
+ scipy>=0.19.0
+ termcolor>=1.1.0
+ tqdm>=4.59.0
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b584f52689b3..170fe787fbed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3616,6 +3616,8 @@ in {
 
   graspologic = callPackage ../development/python-modules/graspologic { };
 
+  great_expectations = callPackage ../development/python-modules/great_expectations { };
+
   greatfet = callPackage ../development/python-modules/greatfet { };
 
   greeclimate = callPackage ../development/python-modules/greeclimate { };
