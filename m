From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.z3c_testsetup: init 0.8.4
Date: Thu, 02 Sep 2021 23:00:37 +0000
Message-ID: <136518.patch.639c831cc747@nixpkgs.nixlore.dev>
In-Reply-To: <136518@nixpkgs.nixlore.dev>
References: <136518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136518/commits/639c831cc747cbd49dd56c40fa92b2efdf562345
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/z3c_testsetup/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/z3c_testsetup/default.nix

diff --git a/pkgs/development/python-modules/z3c_testsetup/default.nix b/pkgs/development/python-modules/z3c_testsetup/default.nix
new file mode 100644
index 000000000000..d8e14a8af91a
--- /dev/null
+++ b/pkgs/development/python-modules/z3c_testsetup/default.nix
@@ -0,0 +1,39 @@
+{ lib, buildPythonPackage, fetchPypi
+, setuptools, zope_testing, martian, six
+, zope_component
+}:
+
+buildPythonPackage rec {
+  pname = "z3c_testsetup";
+  version = "0.8.4";
+
+  src = fetchPypi {
+    pname = "z3c.testsetup";
+    inherit version;
+    sha256 = "f44b09c7fea54dcd37661f8926dd59a987562e9eab999745be3377300cacf6fb";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    zope_testing
+    martian
+    six
+  ];
+
+  checkInputs = [
+    #zope.app.testing # Missing dependency
+    #zope.app.zcmlfiles # Missing dependency
+    zope_component
+  ];
+  doCheck = false;
+
+  pythonImportsCheck = [ "z3c.testsetup" ];
+
+  meta = with lib; {
+    description = "Easier test setup for Zope 3 projects and other Python packages";
+    downloadPage = "https://pypi.org/project/z3c.testsetup/";
+    homepage = "https://github.com/zopefoundation/z3c.testsetup";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de99651cca6a..9d94a099309b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9628,6 +9628,8 @@ in {
 
   z3c-checkversions = callPackage ../development/python-modules/z3c-checkversions { };
 
+  z3c_testsetup = callPackage ../development/python-modules/z3c_testsetup { };
+
   z3 = (toPythonModule (pkgs.z3.override {
     inherit python;
   })).python;
