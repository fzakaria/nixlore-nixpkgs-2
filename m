From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] baycomp: init at 1.0.2
Date: Tue, 03 Jan 2023 22:00:29 +0000
Message-ID: <208939.patch.7826fd2f7e2c@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/7826fd2f7e2cd3eea73310acaee9fef26b145928
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/baycomp/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/baycomp/default.nix

diff --git a/pkgs/development/python-modules/baycomp/default.nix b/pkgs/development/python-modules/baycomp/default.nix
new file mode 100644
index 000000000000..8eab37c0ffa9
--- /dev/null
+++ b/pkgs/development/python-modules/baycomp/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, setuptools
+, setuptools-scm
+, matplotlib
+, numpy
+, scipy
+}:
+
+buildPythonPackage rec {
+  pname = "baycomp";
+  version = "1.0.2";
+  format = "setuptools";
+  disabled = pythonOlder "3";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-xDRywWvXzfSITdTHPdMH5KPacJf+Scg81eiNdRQpI7A=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    matplotlib
+    numpy
+    scipy
+  ];
+
+  pythonImportsCheck = [ "baycomp" ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A library for Bayesian comparison of classifiers";
+    homepage = "https://baycomp.readthedocs.io";
+    changelog = "https://github.com/janezd/baycomp/releases/tag/v${version}";
+    downloadPage = "https://pypi.org/project/baycomp/#files";
+    license = licenses.mit;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a31d5d1a3876..780bf69a350e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1167,6 +1167,8 @@ self: super: with self; {
 
   batinfo = callPackage ../development/python-modules/batinfo { };
 
+  baycomp = callPackage ../development/python-modules/baycomp { };
+
   bayesian-optimization = callPackage ../development/python-modules/bayesian-optimization { };
 
   bayespy = callPackage ../development/python-modules/bayespy { };
