From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.pymc: unstable-2022-05-23 -> 4.0.0
Date: Sun, 05 Jun 2022 09:07:54 +0000
Message-ID: <176349.patch.125e150cd230@nixpkgs.nixlore.dev>
In-Reply-To: <176349@nixpkgs.nixlore.dev>
References: <176349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176349/commits/125e150cd230087a782b9eabf731b7d7a6bffc20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rename to pymc
- use pythonRelaxDepsHook
---
 .../python-modules/pymc/default.nix           | 71 +++++++++++++++++++
 .../python-modules/pymc3/default.nix          | 64 -----------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 73 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/development/python-modules/pymc/default.nix
 delete mode 100644 pkgs/development/python-modules/pymc3/default.nix

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
new file mode 100644
index 000000000000..4fce3800ef1f
--- /dev/null
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -0,0 +1,71 @@
+{ lib
+, aeppl
+, aesara
+, arviz
+, buildPythonPackage
+, cachetools
+, cloudpickle
+, fastprogress
+, fetchFromGitHub
+, numpy
+, pythonOlder
+, pythonRelaxDepsHook
+, scipy
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "pymc";
+  version = "4.0.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "pymc-devs";
+    repo = "pymc";
+    rev = "v${version}";
+    hash = "sha256-ZMuDQJ+bmrQlrem/OqU/hIie3ZQkAqayU3N8ZtaW7xo=";
+  };
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    aeppl
+    aesara
+    arviz
+    cachetools
+    cloudpickle
+    fastprogress
+    numpy
+    scipy
+    typing-extensions
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace ', "pytest-cov"' ""
+  '';
+
+  pythonRelaxDeps = [
+    "aesara"
+    "aeppl"
+  ];
+
+  # The test suite is computationally intensive and test failures are not
+  # indicative for package usability hence tests are disabled by default.
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pymc"
+  ];
+
+  meta = with lib; {
+    description = "Bayesian estimation, particularly using Markov chain Monte Carlo (MCMC)";
+    homepage = "https://github.com/pymc-devs/pymc3";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nidabdella ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
deleted file mode 100644
index 1d31188c9c89..000000000000
--- a/pkgs/development/python-modules/pymc3/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, aeppl
-, aesara
-, arviz
-, buildPythonPackage
-, cachetools
-, cloudpickle
-, fastprogress
-, fetchFromGitHub
-, numpy
-, pythonOlder
-, scipy
-, typing-extensions
-}:
-
-buildPythonPackage rec {
-  pname = "pymc3";
-  version = "unstable-2022-05-23";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "pymc-devs";
-    repo = "pymc3";
-    rev = "b5a5b569779673914c9420c1cc0135b118505ff5";
-    hash = "sha256-vkIFwdjX2Rex8oqscVMP4xh0K4bjmN/RL7aQmOI//Dw=";
-  };
-
-  propagatedBuildInputs = [
-    aeppl
-    aesara
-    arviz
-    cachetools
-    cloudpickle
-    fastprogress
-    numpy
-    scipy
-    typing-extensions
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace ', "pytest-cov"' ""
-    substituteInPlace requirements.txt \
-      --replace "aesara==2.6.2" "aesara" \
-      --replace "aeppl==0.0.28" "aeppl"
-  '';
-
-  # The test suite is computationally intensive and test failures are not
-  # indicative for package usability hence tests are disabled by default.
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "pymc"
-  ];
-
-  meta = with lib; {
-    description = "Bayesian estimation, particularly using Markov chain Monte Carlo (MCMC)";
-    homepage = "https://github.com/pymc-devs/pymc3";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nidabdella ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2a17eb067b88..0e58d7b976c4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -112,6 +112,7 @@ mapAliases ({
   pyGtkGlade = throw "Glade support for pygtk has been removed"; # added 2022-01-15
   pycallgraph = throw "pycallgraph has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
+  pymc3 = pymc; # added 2022-06-05, module was rename starting with 4.0.0
   pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
   pyreadability = readability-lxml; # added 2022-05-24
   pysmart-smartx = pysmart; # added 2021-10-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2dfd23222dd..8da9937cbc03 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7570,7 +7570,7 @@ in {
 
   pymbolic = callPackage ../development/python-modules/pymbolic { };
 
-  pymc3 = callPackage ../development/python-modules/pymc3 { };
+  pymc = callPackage ../development/python-modules/pymc { };
 
   pymdstat = callPackage ../development/python-modules/pymdstat { };
 
