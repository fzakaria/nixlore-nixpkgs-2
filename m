From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cxxtest: build using python3
Date: Thu, 29 Apr 2021 17:33:32 +0000
Message-ID: <121179.patch.7c938486c874@nixpkgs.nixlore.dev>
In-Reply-To: <121179@nixpkgs.nixlore.dev>
References: <121179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121179/commits/7c938486c874d3b9a28d402a719b8d5765aab794
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is 2021 we should start moving everything to python3 :-)

I randomly saw this package on hydra and thought it might be a good candidate to port.

The project follows a very unique approach to supporting python3. The
python3 code is in a subdirectory of the python directory and the
setup.py changes into that directory during execution when python3 is
detected. This required changing a few directories in our build script
to match that layout.

Also the python package `ply` is now a dependency as they are using it
for parsing C++ code.

When reviewing this do not be confused by the first test result line
that says that zero tests have been ran. Tests are being executed in the
postCheck phase (after compiling the test binary).
---
 pkgs/development/libraries/cxxtest/default.nix | 17 +++++++++++++----
 pkgs/top-level/all-packages.nix                |  2 +-
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/cxxtest/default.nix b/pkgs/development/libraries/cxxtest/default.nix
index 3469cda3fc70..eaa13701482c 100644
--- a/pkgs/development/libraries/cxxtest/default.nix
+++ b/pkgs/development/libraries/cxxtest/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonApplication, fetchFromGitHub }:
+{ lib, buildPythonApplication, fetchFromGitHub, ply }:
 
 buildPythonApplication rec {
   pname = "cxxtest";
@@ -13,13 +13,22 @@ buildPythonApplication rec {
 
   sourceRoot = "source/python";
 
+  propagatedBuildInputs = [
+    ply
+  ];
+
   postCheck = ''
-    python scripts/cxxtestgen --error-printer -o build/GoodSuite.cpp ../test/GoodSuite.h
-    $CXX -I.. -o build/GoodSuite build/GoodSuite.cpp
-    build/GoodSuite
+    python scripts/cxxtestgen --error-printer -o python3/build/GoodSuite.cpp ../test/GoodSuite.h
+    $CXX -I.. -o python3/build/GoodSuite python3/build/GoodSuite.cpp
+    python3/build/GoodSuite
+  '';
+
+  preInstall = ''
+    pushd python3
   '';
 
   postInstall = ''
+    popd
     mkdir -p "$out/include"
     cp -r ../cxxtest "$out/include"
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ff218311e93..1241d94ff2eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13485,7 +13485,7 @@ in
 
   cxxopts = callPackage ../development/libraries/cxxopts { };
 
-  cxxtest = python2Packages.callPackage ../development/libraries/cxxtest { };
+  cxxtest = python3Packages.callPackage ../development/libraries/cxxtest { };
 
   cypress = callPackage ../development/web/cypress { };
 
