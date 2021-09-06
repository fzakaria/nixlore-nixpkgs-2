From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] pythonPackages.openstack-pbr: moved to openstack
Date: Mon, 06 Sep 2021 00:54:30 +0000
Message-ID: <136825.patch.fb9d2d1cf2f5@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/fb9d2d1cf2f507967aa840cbeb971fb4bb73cbf6
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openstack/pbr/default.nix  | 34 +++++++++++++++++++
 .../python-modules/pbr/default.nix            | 20 -----------
 pkgs/top-level/python-packages.nix            |  5 +--
 3 files changed, 37 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/openstack/pbr/default.nix
 delete mode 100644 pkgs/development/python-modules/pbr/default.nix

diff --git a/pkgs/development/python-modules/openstack/pbr/default.nix b/pkgs/development/python-modules/openstack/pbr/default.nix
new file mode 100644
index 000000000000..c26e0b93f185
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/pbr/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchPypi
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "openstack-pbr";
+  version = "5.6.0";
+
+  src = fetchPypi {
+    pname = "pbr";
+    inherit version;
+    sha256 = "42df03e7797b796625b1029c0400279c7c34fd7df24a7d7818a1abb5b38710dd";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    $out/bin/pbr --version | grep ${version} > /dev/null
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "pbr" ];
+
+  meta = with lib; {
+    description = "Python Build Reasonableness";
+    downloadPage = "https://github.com/openstack/pbr";
+    homepage = "http://docs.openstack.org/developer/pbr/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
deleted file mode 100644
index 9ce3d72a20d9..000000000000
--- a/pkgs/development/python-modules/pbr/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "pbr";
-  version = "5.6.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "42df03e7797b796625b1029c0400279c7c34fd7df24a7d7818a1abb5b38710dd";
-  };
-
-  # circular dependencies with fixtures
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "http://docs.openstack.org/developer/pbr/";
-    license = licenses.asl20;
-    description = "Python Build Reasonableness";
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19ca4df0d28d..4cd55b3c036b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5081,6 +5081,9 @@ in {
 
   opensimplex = callPackage ../development/python-modules/opensimplex { };
 
+  openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
+    pbr = self.openstack-pbr; # Alias added 2021-09-05
+
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
   opentracing = callPackage ../development/python-modules/opentracing { };
@@ -5260,8 +5263,6 @@ in {
 
   pbkdf2 = callPackage ../development/python-modules/pbkdf2 { };
 
-  pbr = callPackage ../development/python-modules/pbr { };
-
   pc-ble-driver-py = toPythonModule (callPackage ../development/python-modules/pc-ble-driver-py { });
 
   pcpp = callPackage ../development/python-modules/pcpp { };
