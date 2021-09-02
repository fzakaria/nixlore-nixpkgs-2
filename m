From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pythonPackages.zope_zc_zdaemonrecipe: init 1.0.0
Date: Thu, 02 Sep 2021 18:31:18 +0000
Message-ID: <136491.patch.f160419e0967@nixpkgs.nixlore.dev>
In-Reply-To: <136491@nixpkgs.nixlore.dev>
References: <136491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491/commits/f160419e09677a026eb23ff2f92e63297ee73f0c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope_zc_zdaemonrecipe/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/zope_zc_zdaemonrecipe/default.nix

diff --git a/pkgs/development/python-modules/zope_zc_zdaemonrecipe/default.nix b/pkgs/development/python-modules/zope_zc_zdaemonrecipe/default.nix
new file mode 100644
index 000000000000..ff8f15372c6f
--- /dev/null
+++ b/pkgs/development/python-modules/zope_zc_zdaemonrecipe/default.nix
@@ -0,0 +1,38 @@
+{ lib, buildPythonPackage, fetchPypi
+, setuptools, zc_buildout, zconfig/*, zope_zc_recipe_egg */
+, six, zdaemon, zope_testing, zope_testrunner
+}:
+
+buildPythonPackage rec {
+  pname = "zope_zc_zdaemonrecipe";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    pname = "zc.zdaemonrecipe";
+    inherit version;
+    sha256 = "e89693f40655164c818f04ff7e70d858eae809598a0afea406f201d025722b43";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    zc_buildout
+    #zope_zc_recipe_egg # `zc.recipe.egg` is broken!
+    zconfig
+  ];
+
+  checkInputs = [
+    six
+    zdaemon
+    zope_testing
+    zope_testrunner
+  ];
+
+  meta = with lib; {
+    broken = true;
+    description = "ZC Buildout recipe for zdaemon scripts";
+    downloadPage = "https://pypi.org/project/zc.zdaemonrecipe";
+    homepage = "https://github.com/zopefoundation/zc.zdaemonrecipe";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75130e447f06..ad3e89a1ccd7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9760,6 +9760,8 @@ in {
 
   zope_zc_recipe_deployment = callPackage ../development/python-modules/zope_zc_recipe_deployment { };
 
+  zope_zc_zdaemonrecipe = callPackage ../development/python-modules/zope_zc_zdaemonrecipe { };
+
   zopfli = callPackage ../development/python-modules/zopfli { };
 
   zstandard = callPackage ../development/python-modules/zstandard { };
