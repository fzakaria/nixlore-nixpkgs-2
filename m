From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/77] pythonPackages.pyathena: init at 2.3.0
Date: Mon, 14 Jun 2021 18:18:07 +0000
Message-ID: <126862.patch.7c02bd1fae16@nixpkgs.nixlore.dev>
In-Reply-To: <126862@nixpkgs.nixlore.dev>
References: <126862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126862/commits/7c02bd1fae16824d208d81ba4461f5d5d0ea8537
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyathena/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyathena/default.nix

diff --git a/pkgs/development/python-modules/pyathena/default.nix b/pkgs/development/python-modules/pyathena/default.nix
new file mode 100644
index 000000000000..c7a8599a048a
--- /dev/null
+++ b/pkgs/development/python-modules/pyathena/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sqlalchemy
+, boto3
+, botocore
+, pandas
+, tenacity
+}:
+
+buildPythonPackage rec {
+  pname = "pyathena";
+  version = "2.3.0";
+
+  src = fetchPypi {
+    pname = "PyAthena";
+    inherit version;
+    sha256 = "08fl653yayvqi991zvcai5ifcxwy9ip6xh0cr3lbimggjnjgwsl5";
+  };
+
+  # Nearly all tests depend on a working AWS Athena instance,
+  # therefore deactivating them.
+  # https://github.com/laughingman7743/PyAthena/#testing
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    boto3
+    botocore
+    pandas
+    tenacity
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/laughingman7743/PyAthena/";
+    license = licenses.mit;
+    description = "Python DB API 2.0 (PEP 249) client for Amazon Athena";
+    maintainers = with maintainers; [ turion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e284963befd..69a09baaef56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5494,6 +5494,8 @@ in {
 
   pyasn1-modules = callPackage ../development/python-modules/pyasn1-modules { };
 
+  pyathena = callPackage ../development/python-modules/pyathena { };
+
   pyatmo = callPackage ../development/python-modules/pyatmo { };
 
   pyatspi = callPackage ../development/python-modules/pyatspi { };
