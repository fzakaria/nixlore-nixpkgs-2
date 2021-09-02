From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pythonPackages.zope_bobo: init 2.4.0
Date: Thu, 02 Sep 2021 18:31:12 +0000
Message-ID: <136491.patch.6bc8f32f36d9@nixpkgs.nixlore.dev>
In-Reply-To: <136491@nixpkgs.nixlore.dev>
References: <136491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491/commits/6bc8f32f36d916f924929f716858336fe9c5e70b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope_bobo/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/zope_bobo/default.nix

diff --git a/pkgs/development/python-modules/zope_bobo/default.nix b/pkgs/development/python-modules/zope_bobo/default.nix
new file mode 100644
index 000000000000..c66d1d03e0c4
--- /dev/null
+++ b/pkgs/development/python-modules/zope_bobo/default.nix
@@ -0,0 +1,48 @@
+{ lib, buildPythonPackage, fetchPypi
+, webob, six
+, zope_bobodoctestumentation, setuptools, zc_buildout, flake8, check-manifest, check-python-versions, coverage, coverage-python-version, zope_testrunner
+}:
+
+buildPythonPackage rec {
+  pname = "zope_bobo";
+  version = "2.4.0";
+
+  src = fetchPypi {
+    pname = "bobo";
+    inherit version;
+    sha256 = "993711b05f4db31829fb85288be95d8d75228fa48987bda812ab54219490e3b3";
+  };
+
+  propagatedBuildInputs = [
+    webob
+    six
+  ];
+
+  checkInputs = [
+    zope_bobodoctestumentation
+    setuptools
+    (zc_buildout.overridePythonAttrs (oldAttrs: rec { doCheck = false; }))
+    flake8
+    check-manifest
+    check-python-versions
+    coverage
+    coverage-python-version
+    zope_testrunner
+  ];
+  checkPhase = ''
+    runHook preCheck
+    zope-testrunner --test-path=src
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "bobo" "boboserver" ];
+
+  meta = with lib; {
+    description = "A light-weight framework for creating WSGI web applications.";
+    longDescription = "Provides mapping URLs to objects and calling objects to generate HTTP responses.";
+    downloadPage = "https://pypi.org/project/bobo/";
+    homepage = "https://github.com/zopefoundation/bobo/";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7bf364e8bf9..912d2c5821c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9706,6 +9706,10 @@ in {
 
   zodbpickle = callPackage ../development/python-modules/zodbpickle { };
 
+  zope_bobo = callPackage ../development/python-modules/zope_bobo { };
+
+  zope_bobodoctestumentation = callPackage ../development/python-modules/zope_bobodoctestumentation { };
+
   zope_broken = callPackage ../development/python-modules/zope_broken { };
 
   zope_component = callPackage ../development/python-modules/zope_component { };
