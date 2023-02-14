From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.etcd3: init at 0.12.0
Date: Tue, 14 Feb 2023 17:49:11 +0000
Message-ID: <216349.patch.6525216afc5f@nixpkgs.nixlore.dev>
In-Reply-To: <216349@nixpkgs.nixlore.dev>
References: <216349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216349/commits/6525216afc5f8587e469711ddc788329e9aff431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/etcd3/default.nix          | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/etcd3/default.nix

diff --git a/pkgs/development/python-modules/etcd3/default.nix b/pkgs/development/python-modules/etcd3/default.nix
new file mode 100644
index 000000000000..b63739bda990
--- /dev/null
+++ b/pkgs/development/python-modules/etcd3/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, etcd
+, fetchPypi
+, grpcio
+, hypothesis
+, mock
+, pifpaf
+, protobuf
+, pytestCheckHook
+, tenacity
+}:
+
+buildPythonPackage rec {
+  pname = "etcd3";
+  version = "0.12.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-iacEyzib8KAQofoFDOGTQtI79jcevaHCHP6P8+1IhyY=";
+  };
+
+  postPatch = ''
+    # forces test requirements at install
+    substituteInPlace setup.py \
+      --replace "tests_require=test_requirements" ""
+  '';
+
+  propagatedBuildInputs = [
+    grpcio
+    protobuf
+    tenacity
+  ];
+
+  # incompatible with our hypothesis version
+  doCheck = false;
+
+  nativeCheckInputs = [
+    etcd
+    hypothesis
+    mock
+    pifpaf
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    pifpaf -e PYTHON run etcd --cluster
+  '';
+
+  pythonImportsCheck = [ "etcd3" ];
+
+  meta = with lib; {
+    description = "Python client for the etcd3 API";
+    homepage = "https://github.com/kragniz/python-etcd3";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c81a8bff1324..f568f42e7741 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3093,6 +3093,10 @@ self: super: with self; {
 
   etcd = callPackage ../development/python-modules/etcd { };
 
+  etcd3 = callPackage ../development/python-modules/etcd3 {
+    inherit (pkgs) etcd;
+  };
+
   ete3 = callPackage ../development/python-modules/ete3 { };
 
   etelemetry = callPackage ../development/python-modules/etelemetry { };
