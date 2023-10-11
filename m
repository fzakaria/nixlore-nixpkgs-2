From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.prefect-dask: init at 0.2.6
Date: Wed, 11 Oct 2023 18:01:13 +0000
Message-ID: <260496.patch.a23f89eedaad@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496/commits/a23f89eedaad26232beac7c2a4c5e277fdd7452c
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prefect-dask/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/prefect-dask/default.nix

diff --git a/pkgs/development/python-modules/prefect-dask/default.nix b/pkgs/development/python-modules/prefect-dask/default.nix
new file mode 100644
index 000000000000..4da6ef4bf3f7
--- /dev/null
+++ b/pkgs/development/python-modules/prefect-dask/default.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, lib
+, buildPythonPackage
+, fetchPypi
+, coverage
+, distributed
+, mock
+, prefect
+, dask
+}:
+
+
+
+buildPythonPackage rec {
+
+  pname = "prefect-dask";
+  version = "0.2.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-MjY13K/K8mmBORnHUhUrVIPj/XKwozOnd/UnWRLiWrk=";
+  };
+
+  propagatedBuildInputs = [
+    prefect
+    mock
+    distributed
+    coverage
+    dask
+  ];
+
+  # tests require a database
+  doCheck = false;
+
+  pythonImportsCheck = [ "prefect_dask" ];
+
+  meta = with lib; {
+    description = "Prefect integrations with the Dask execution framework";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nviets ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a28d67406686..c21c557264c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9752,6 +9752,8 @@ self: super: with self; {
 
   prefect = callPackage ../development/python-modules/prefect { };
 
+  prefect-dask = callPackage ../development/python-modules/prefect-dask { };
+
   prefixed = callPackage ../development/python-modules/prefixed { };
 
   pre-commit-hooks = callPackage ../development/python-modules/pre-commit-hooks { };
