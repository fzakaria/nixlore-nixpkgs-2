From: "Eduard Bopp" <eduard.bopp@aepsil0n.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.pandas:_1.1.5_=E2=86=92_1.2.3?=
Date: Fri, 05 Mar 2021 15:40:56 +0000
Message-ID: <115199.patch.e5db1bbce70e@nixpkgs.nixlore.dev>
In-Reply-To: <115199@nixpkgs.nixlore.dev>
References: <115199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115199/commits/e5db1bbce70e618b9d00cb12633aa463ba6d6529
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 832297c979de..cb87b0ffcb70 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -28,14 +28,12 @@
 
 buildPythonPackage rec {
   pname = "pandas";
-  version = "1.1.5";
+  version = "1.2.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "06vhk75hmzgv1sfbjzgnsw9x10h7y6bd6s6z7d6lfnn7wcgc83zi";
+    sha256 = "sha256-328QuFrveluyUlmtZRrRzB1rsJAAWVyrR+cYy6wlCx0=";
   };
-  # See https://github.com/scipy/scipy/issues/13585 and https://github.com/pandas-dev/pandas/pull/40020
-  patches = [ ./fix-tests.patch ];
 
   nativeBuildInputs = [ cython ];
   buildInputs = lib.optional stdenv.isDarwin libcxx;
@@ -106,6 +104,10 @@ buildPythonPackage rec {
     "test_clipboard"
   ];
 
+  disabledTestPaths = [
+    "tests/io"
+  ];
+
   # tests have relative paths, and need to reference compiled C extensions
   # so change directory where `import .test` is able to be resolved
   preCheck = ''
