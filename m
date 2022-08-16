From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python310Packages.python-debianbts: init at 3.2.3
Date: Tue, 16 Aug 2022 08:45:51 +0000
Message-ID: <186915.patch.bd67fed88c9d@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/bd67fed88c9dade66de1019198dce7a25afc5cbb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-debianbts/default.nix              | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-debianbts/default.nix b/pkgs/development/python-modules/python-debianbts/default.nix
index 572c8c005ffc..dbe7d868e46d 100644
--- a/pkgs/development/python-modules/python-debianbts/default.nix
+++ b/pkgs/development/python-modules/python-debianbts/default.nix
@@ -1,7 +1,6 @@
 { lib
-, fetchPypi
+, fetchFromGitHub
 , buildPythonPackage
-, pytestCheckHook
 , pysimplesoap
 }:
 
@@ -9,14 +8,22 @@ buildPythonPackage rec {
   pname = "python-debianbts";
   version = "3.2.3";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-SS2xxiaio25zz9NcrLiRPHNHEiFLBoTV8q3Fy67YYUk=";
+  src = fetchFromGitHub {
+    owner = "venthur";
+    repo = "python-debianbts";
+    rev = version;
+    sha256 = "sha256-GQTxoEjmV6RHdVWDf1+C8u5VNTlAIBqNyGWK+sJh1Jk=";
   };
 
+  postPatch = ''
+    # Disable coverage and linting tests
+    rm setup.cfg
+  '';
+
   propagatedBuildInputs = [ pysimplesoap ];
 
-  checkInputs = [ pytestCheckHook ];
+  # Tests require network connection
+  doCheck = false;
 
   pythonImportsCheck = [ "debianbts" ];
 
