From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.agate-sql: use fetchPypi
Date: Fri, 12 Mar 2021 10:46:25 +0000
Message-ID: <116042.patch.fdc4f59ef314@nixpkgs.nixlore.dev>
In-Reply-To: <116042@nixpkgs.nixlore.dev>
References: <116042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116042/commits/fdc4f59ef31458ddcf814d744c9a6fb9788d3b23
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agate-sql/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/agate-sql/default.nix b/pkgs/development/python-modules/agate-sql/default.nix
index 7bbfc623d35b..890f44b4ad38 100644
--- a/pkgs/development/python-modules/agate-sql/default.nix
+++ b/pkgs/development/python-modules/agate-sql/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , isPy27
-, fetchFromGitHub
+, fetchPypi
 , agate
 , sqlalchemy
 , crate
@@ -15,11 +15,9 @@ buildPythonPackage rec {
 
   disabled = isPy27;
 
-  src = fetchFromGitHub {
-    owner = "wireservice";
-    repo = "agate-sql";
-    rev = version;
-    sha256 = "16rijcnvxrvw9mmyk4228dalrr2qb74y649g1l6qifiabx5ij78s";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "056dc9e587fbdfdf3f1c9950f4793a5ee87622c19deba31aa0a6d6681816dcde";
   };
 
   propagatedBuildInputs = [ agate sqlalchemy ];
