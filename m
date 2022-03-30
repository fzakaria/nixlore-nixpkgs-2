From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.hypothesmith: make tests faster
Date: Wed, 30 Mar 2022 17:19:03 +0000
Message-ID: <166443.patch.dd23cb589430@nixpkgs.nixlore.dev>
In-Reply-To: <166443@nixpkgs.nixlore.dev>
References: <166443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166443/commits/dd23cb5894305ec2ec8d6c7cb20fba7121c25449
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-xdist distributes tests across CPUs

8 minutes -> 1 minute

fork the tests
---
 .../python-modules/hypothesmith/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesmith/default.nix b/pkgs/development/python-modules/hypothesmith/default.nix
index ee8b897154bd..2273279ba308 100644
--- a/pkgs/development/python-modules/hypothesmith/default.nix
+++ b/pkgs/development/python-modules/hypothesmith/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, hypothesis, lark, libcst, black, parso, pytestCheckHook, pytest-cov, pytest-xdist }:
+{ lib, buildPythonPackage, fetchPypi, hypothesis, lark, libcst, black, parso, pytestCheckHook, pytest-xdist }:
 
 buildPythonPackage rec {
   pname = "hypothesmith";
@@ -15,9 +15,13 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ hypothesis lark libcst ];
 
-  checkInputs = [ black parso pytestCheckHook pytest-cov pytest-xdist ];
+  checkInputs = [ black parso pytestCheckHook pytest-xdist ];
 
-  pytestFlagsArray = [ "-v" ];  # tests are fairly slow, prevents timeout due to no stdout printing
+  preCheck = ''
+    rm tox.ini # no coverage testing
+  '';
+
+  pytestFlagsArray = [ "-n $NIX_BUILD_CORES" "--forked" ]; # makes the tests much faster. requires pytest-xdist
   pythonImportsCheck = [ "hypothesmith" ];
 
   meta = with lib; {
