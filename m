From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python2Packages.numpy: fix format and folder ests are run in
Date: Thu, 15 Sep 2022 12:22:25 +0000
Message-ID: <191327.patch.dd2f9caaf6f3@nixpkgs.nixlore.dev>
In-Reply-To: <191327@nixpkgs.nixlore.dev>
References: <191327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191327/commits/dd2f9caaf6f3eab5ef0c042d1aa61afd6367e49c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/numpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python2-modules/numpy/default.nix b/pkgs/development/python2-modules/numpy/default.nix
index b1d71bd66f36..99b0242340a3 100644
--- a/pkgs/development/python2-modules/numpy/default.nix
+++ b/pkgs/development/python2-modules/numpy/default.nix
@@ -39,7 +39,7 @@ let
 in buildPythonPackage rec {
   pname = "numpy";
   version = "1.16.6";
-  format = "pyproject.toml";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
@@ -73,7 +73,7 @@ in buildPythonPackage rec {
 
   checkPhase = ''
     runHook preCheck
-    pushd dist
+    pushd "$out"
     ${python.interpreter} -c 'import numpy; numpy.test("fast", verbose=10)'
     popd
     runHook postCheck
