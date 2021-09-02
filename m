From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pythonPackages.zope_zc_recipe_deployment: init 1.3.0
Date: Thu, 02 Sep 2021 18:31:17 +0000
Message-ID: <136491.patch.a2b80cc5f34f@nixpkgs.nixlore.dev>
In-Reply-To: <136491@nixpkgs.nixlore.dev>
References: <136491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491/commits/a2b80cc5f34fe590d2ae340a5fe70b2aa25f4357
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope_zc_recipe_deployment/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/zope_zc_recipe_deployment/default.nix

diff --git a/pkgs/development/python-modules/zope_zc_recipe_deployment/default.nix b/pkgs/development/python-modules/zope_zc_recipe_deployment/default.nix
new file mode 100644
index 000000000000..251a73d613bf
--- /dev/null
+++ b/pkgs/development/python-modules/zope_zc_recipe_deployment/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchPypi
+, setuptools, six
+, zc_buildout, zope_testing, zope_testrunner
+}:
+
+buildPythonPackage rec {
+  pname = "zope_zc_recipe_deployment";
+  version = "1.3.0";
+
+  src = fetchPypi {
+    pname = "zc.recipe.deployment";
+    inherit version;
+    sha256 = "003f7ef6c099cfdd9c4f11b00ec03343bd4ded947f131e8c666d0be966a59803";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    six
+  ];
+
+  checkInputs = [
+    zc_buildout
+    zope_testing
+    zope_testrunner
+  ];
+
+  meta = with lib; {
+    description = "ZC Buildout recipe for Unix deployments";
+    downloadPage = "https://pypi.org/project/zc.recipe.deployment/";
+    homepage = "https://github.com/zopefoundation/zc.recipe.deployment";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae8f8363bfd2..75130e447f06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9758,6 +9758,8 @@ in {
 
   zope_testrunner = callPackage ../development/python-modules/zope_testrunner { };
 
+  zope_zc_recipe_deployment = callPackage ../development/python-modules/zope_zc_recipe_deployment { };
+
   zopfli = callPackage ../development/python-modules/zopfli { };
 
   zstandard = callPackage ../development/python-modules/zstandard { };
