From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/36] python3Packages.pymodbus: 3.0.2 -> 3.1.2
Date: Wed, 01 Feb 2023 23:23:31 +0000
Message-ID: <214070.patch.f2898ed00ad7@nixpkgs.nixlore.dev>
In-Reply-To: <214070@nixpkgs.nixlore.dev>
References: <214070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214070/commits/f2898ed00ad78f92feefe5a214314f3d2894e2c8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pymodbus-dev/pymodbus/releases/tag/v3.1.0
https://github.com/pymodbus-dev/pymodbus/releases/tag/v3.1.1
https://github.com/pymodbus-dev/pymodbus/releases/tag/v3.1.2
---
 .../python-modules/pymodbus/default.nix        | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index 1aba805c59dc..a6e3f5eb9a74 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -10,6 +10,8 @@
 , pyserial
 , pyserial-asyncio
 , pytest-asyncio
+, pytest-rerunfailures
+, pytest-xdist
 , pytestCheckHook
 , redis
 , sqlalchemy
@@ -19,13 +21,14 @@
 
 buildPythonPackage rec {
   pname = "pymodbus";
-  version = "3.0.2";
+  version = "3.1.2";
+  format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "riptideio";
+    owner = "pymodbus-dev";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-7zuFKJuKc+J4g7qoK22xed8dmXJatQbQXz4aKAOcvN8=";
+    hash = "sha256-kae/TADu23NnCrXkJ/dkDBNIgBm/+BxXf+lh8uMxz/s=";
   };
 
   # Twisted asynchronous version is not supported due to a missing dependency
@@ -43,12 +46,18 @@ buildPythonPackage rec {
     asynctest
     mock
     pytest-asyncio
+    pytest-rerunfailures
+    pytest-xdist
     pytestCheckHook
     redis
     sqlalchemy
     twisted
   ];
 
+  pytestFlagsArray = [
+    "--reruns" "3" # Racy socket tests
+  ];
+
   pythonImportsCheck = [ "pymodbus" ];
 
   meta = with lib; {
@@ -59,7 +68,8 @@ buildPythonPackage rec {
       also be used without any third party dependencies if a more
       lightweight project is needed.
     '';
-    homepage = "https://github.com/riptideio/pymodbus";
+    homepage = "https://github.com/pymodbus-dev/pymodbus";
+    changelog = "https://github.com/pymodbus-dev/pymodbus/releases/tag/v${version}";
     license = with licenses; [ bsd3 ];
     maintainers = with maintainers; [ fab ];
   };
