From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.martian: init 1.4
Date: Thu, 02 Sep 2021 22:35:01 +0000
Message-ID: <136516.patch.843b1b2e2223@nixpkgs.nixlore.dev>
In-Reply-To: <136516@nixpkgs.nixlore.dev>
References: <136516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136516/commits/843b1b2e22237afc0db7b5f4c29f6e3b0b98e4e6
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/martian/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/martian/default.nix

diff --git a/pkgs/development/python-modules/martian/default.nix b/pkgs/development/python-modules/martian/default.nix
new file mode 100644
index 000000000000..118694c0a9ce
--- /dev/null
+++ b/pkgs/development/python-modules/martian/default.nix
@@ -0,0 +1,45 @@
+{ lib, buildPythonPackage, fetchPypi, callPackage
+, setuptools, zc_buildout, zope_interface, six
+# tox, zope_testing, zope_testrunner, coverage#, zc_recipe_testrunner
+}:
+
+buildPythonPackage rec {
+  pname = "martian";
+  version = "1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b4b48f3004f9b30789ef4fba7bb5748ff0522a80d9906b78e61fa7d1ae060883";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    zc_buildout
+    zope_interface
+    six
+  ];
+
+  # checkInputs = [
+  #   #zc_recipe_testrunner # Missing dependency blocked on 'zc.recipe.egg'
+  #   zope_testing
+  #   tox
+  #   coverage
+  #   zope_testrunner
+  # ];
+  # checkPhase = ''
+  #   runHook preCheck
+  #   zope-testrunner --test-path=src []
+  #   runHook postCheck
+  # '';
+  doCheck = false;
+
+  pythonImportsCheck = [ "martian" ];
+
+  meta = with lib; {
+    description = "A library to embed configuration information in Python code";
+    downloadPage = "https://pypi.org/project/martian/";
+    homepage = "https://github.com/zopefoundation/martian";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de99651cca6a..280bbaf8cc1d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4413,6 +4413,8 @@ in {
 
   marshmallow-sqlalchemy = callPackage ../development/python-modules/marshmallow-sqlalchemy { };
 
+  martian = callPackage ../development/python-modules/martian { };
+
   mask-rcnn = callPackage ../development/python-modules/mask-rcnn { };
 
   mastodon-py = callPackage ../development/python-modules/mastodon-py { };
