From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyarrow: add cuda support
Date: Sat, 07 May 2022 15:18:48 +0000
Message-ID: <171959.patch.fc03f7f6cad9@nixpkgs.nixlore.dev>
In-Reply-To: <171959@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959/commits/fc03f7f6cad969be11133ba6ff43bb6be1124be0
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 141d90a5a971..2ed9f28de266 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -11,6 +11,7 @@
 , fsspec
 , hypothesis
 , numpy
+, numba
 , pandas
 , pytestCheckHook
 , pytest-lazy-fixture
@@ -35,7 +36,8 @@ buildPythonPackage rec {
   sourceRoot = "apache-arrow-${version}/python";
 
   nativeBuildInputs = [ cmake cython pkg-config setuptools-scm ];
-  propagatedBuildInputs = [ numpy six cloudpickle scipy fsspec cffi ];
+  propagatedBuildInputs = [ numpy six cloudpickle scipy fsspec cffi ]
+    ++ lib.optionals _arrow-cpp.cudaSupport [ numba ];
   checkInputs = [
     hypothesis
     pandas
@@ -45,6 +47,7 @@ buildPythonPackage rec {
 
   PYARROW_BUILD_TYPE = "release";
 
+  PYARROW_WITH_CUDA = zero_or_one _arrow-cpp.cudaSupport;
   PYARROW_WITH_DATASET = zero_or_one true;
   PYARROW_WITH_FLIGHT = zero_or_one _arrow-cpp.enableFlight;
   PYARROW_WITH_HDFS = zero_or_one true;
