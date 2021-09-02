From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.zest_releaser: init 6.22.1
Date: Thu, 02 Sep 2021 23:46:49 +0000
Message-ID: <136523.patch.1b241d1139bf@nixpkgs.nixlore.dev>
In-Reply-To: <136523@nixpkgs.nixlore.dev>
References: <136523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136523/commits/1b241d1139bfa8e0d015ed78f1895dbb8b0def42
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zest_releaser/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/zest_releaser/default.nix

diff --git a/pkgs/development/python-modules/zest_releaser/default.nix b/pkgs/development/python-modules/zest_releaser/default.nix
new file mode 100644
index 000000000000..9ebbf7a3cd06
--- /dev/null
+++ b/pkgs/development/python-modules/zest_releaser/default.nix
@@ -0,0 +1,57 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, setuptools, colorama, requests, six, twine
+, z3c_testsetup, zope_testing, zope_testrunner, wheel, tox, check-manifest, pyroma
+}:
+
+buildPythonPackage rec {
+  pname = "zest_releaser";
+  version = "6.22.1";
+
+  src = fetchFromGitHub {
+    owner = "zestsoftware";
+    repo = "zest.releaser";
+    rev = version;
+    sha256 = "005xmpwzkyg0q89vi485nhjjzi34yj2lpszigcph7y4p1bfzgiv4";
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
+    setuptools
+    colorama
+    requests
+    six
+    twine
+  ];
+
+  checkInputs = [
+    z3c_testsetup
+    zope_testing
+    zope_testrunner
+    wheel
+    tox
+    check-manifest
+    pyroma
+  ];
+  checkPhase = ''
+    tox
+  '';
+  doCheck = false;
+
+  pythonImportsCheck = [ "zest.releaser" ];
+
+  meta = with lib; {
+    description = "A collection of command-line programs to help automating the task of releasing a Python project";
+    downloadPage = "https://pypi.org/project/zest.releaser/";
+    homepage = "https://github.com/zestsoftware/zest.releaser";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de99651cca6a..a01d12005ccf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9662,6 +9662,8 @@ in {
 
   zerorpc = callPackage ../development/python-modules/zerorpc { };
 
+  zest_releaser = callPackage ../development/python-modules/zest_releaser { };
+
   zetup = callPackage ../development/python-modules/zetup { };
 
   zfec = callPackage ../development/python-modules/zfec { };
