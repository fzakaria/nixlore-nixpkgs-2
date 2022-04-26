From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.augmax: disable on older Python releases
Date: Tue, 26 Apr 2022 22:03:39 +0000
Message-ID: <170517.patch.45986a45c091@nixpkgs.nixlore.dev>
In-Reply-To: <170517@nixpkgs.nixlore.dev>
References: <170517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170517/commits/45986a45c09198e179e7d9a932d59b9cca146fc1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/augmax/default.nix         | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
index cda3ff5fbcd2..0b00d4fa5dbe 100644
--- a/pkgs/development/python-modules/augmax/default.nix
+++ b/pkgs/development/python-modules/augmax/default.nix
@@ -1,9 +1,10 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , einops
 , fetchFromGitHub
 , jax
 , jaxlib
-, lib
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,8 @@ buildPythonPackage rec {
   version = "unstable-2022-02-19";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "khdlr";
     repo = pname;
@@ -19,13 +22,22 @@ buildPythonPackage rec {
     sha256 = "046n43v7161w7najzlbi0443q60436xv24nh1mv23yw6psqqhx5i";
   };
 
-  propagatedBuildInputs = [ einops jax ];
+  propagatedBuildInputs = [
+    einops
+    jax
+  ];
 
   # augmax does not have any tests at the time of writing (2022-02-19), but
   # jaxlib is necessary for the pythonImportsCheckPhase.
-  checkInputs = [ jaxlib ];
+  checkInputs = [
+    jaxlib
+  ];
+
+  doCheck = false;
 
-  pythonImportsCheck = [ "augmax" ];
+  pythonImportsCheck = [
+    "augmax"
+  ];
 
   meta = with lib; {
     description = "Efficiently Composable Data Augmentation on the GPU with Jax";
