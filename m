From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python310Packages.etils: 0.7.1 -> 0.8.0
Date: Mon, 05 Sep 2022 06:38:01 +0000
Message-ID: <189813.patch.8efed0770f7a@nixpkgs.nixlore.dev>
In-Reply-To: <189813@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813/commits/8efed0770f7a33c11b1ac4bb863c0f829c1aba18
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etils/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
index a428edc9e887..d40bf842fdb5 100644
--- a/pkgs/development/python-modules/etils/default.nix
+++ b/pkgs/development/python-modules/etils/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "etils";
-  version = "0.7.1";
+  version = "0.8.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-IHwJfdQYDV5asce37ni3v5Rx4SU03qziOx05LevSkvM=";
+    hash = "sha256-0dWve9nHhKJzxOHsz6qP6speBIGghxe1MT+iMdoiqQM=";
   };
 
   nativeBuildInputs = [
@@ -58,8 +58,6 @@ buildPythonPackage rec {
       ++ etree ++ etree-dm ++ etree-jax ++ etree-tf;
   };
 
-  doCheck = false; # disable tests until https://github.com/NixOS/nixpkgs/issues/185273 is resolved
-
   pythonImportsCheck = [
     "etils"
   ];
@@ -80,6 +78,8 @@ buildPythonPackage rec {
     "test_resource_path" # known to fail on Python 3.10, see https://github.com/google/etils/issues/143
   ];
 
+  doCheck = false; # error: infinite recursion encountered
+
   meta = with lib; {
     description = "Collection of eclectic utils for python";
     homepage = "https://github.com/google/etils";
