From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.numpy: fix format and folder to run tests in
Date: Thu, 15 Sep 2022 12:22:24 +0000
Message-ID: <191327.patch.5f292b110ab2@nixpkgs.nixlore.dev>
In-Reply-To: <191327@nixpkgs.nixlore.dev>
References: <191327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191327/commits/5f292b110ab284112d0cce5ab3e9599cfcfbecd1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index c158c615137b..7b4c5178d66b 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -47,7 +47,7 @@ in buildPythonPackage rec {
   # https://github.com/scipy/scipy/issues/15414
   version = "1.23.3";
 
-  format = "pyproject.toml";
+  format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
@@ -89,7 +89,7 @@ in buildPythonPackage rec {
 
   checkPhase = ''
     runHook preCheck
-    pushd dist
+    pushd "$out"
     ${python.interpreter} -c 'import numpy; numpy.test("fast", verbose=10)'
     popd
     runHook postCheck
