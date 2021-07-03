From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fastparquet: 0.5.0 -> 0.6.3
Date: Sat, 03 Jul 2021 15:08:29 +0000
Message-ID: <129140.patch.147ea7381f18@nixpkgs.nixlore.dev>
In-Reply-To: <129140@nixpkgs.nixlore.dev>
References: <129140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129140/commits/147ea7381f18c12dfd4157e89ece250ecb20624f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastparquet/default.nix    | 48 +++++++++++++++----
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
index dc25759afe39..d15d43d692b7 100644
--- a/pkgs/development/python-modules/fastparquet/default.nix
+++ b/pkgs/development/python-modules/fastparquet/default.nix
@@ -1,27 +1,59 @@
-{ lib, buildPythonPackage, fetchFromGitHub, numba, numpy, pandas, pytestrunner
-, thrift, pytestCheckHook, python-snappy, lz4, zstandard, zstd }:
+{ lib
+, buildPythonPackage
+, cramjam
+, fetchFromGitHub
+, fsspec
+, numba
+, numpy
+, pandas
+, pytest-runner
+, thrift
+, pytestCheckHook
+, python-snappy
+, lz4
+, zstandard
+, zstd
+}:
 
 buildPythonPackage rec {
   pname = "fastparquet";
-  version = "0.5.0";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = pname;
     rev = version;
-    sha256 = "17i091kky34m2xivk29fqsyxxxa7v4352n79w01n7ni93za6wana";
+    sha256 = "05lfviijbd403gii4rjxznrkcqslv8akxbn11b4w0wxvllz7l8n1";
   };
 
-  nativeBuildInputs = [ pytestrunner ];
-  propagatedBuildInputs = [ numba numpy pandas thrift ];
-  checkInputs = [ pytestCheckHook python-snappy lz4 zstandard zstd ];
+  nativeBuildInputs = [
+    pytest-runner
+  ];
+
+  propagatedBuildInputs = [
+    cramjam
+    fsspec
+    lz4
+    numba
+    numpy
+    pandas
+    python-snappy
+    thrift
+    zstandard
+    zstd
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
 
   # E   ModuleNotFoundError: No module named 'fastparquet.speedups'
   doCheck = false;
+
   pythonImportsCheck = [ "fastparquet" ];
 
   meta = with lib; {
-    description = "A python implementation of the parquet format";
+    description = "Python implementation of the parquet format";
     homepage = "https://github.com/dask/fastparquet";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ veprbl ];
