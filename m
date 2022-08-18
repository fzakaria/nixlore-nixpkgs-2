From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/bucketstore/default.nix
Date: Thu, 18 Aug 2022 00:15:01 +0000
Message-ID: <187194.patch.95b72e4231fa@nixpkgs.nixlore.dev>
In-Reply-To: <187194@nixpkgs.nixlore.dev>
References: <187194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187194/commits/95b72e4231fa50c7d814dce0bb8c6af59991197e
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bucketstore/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bucketstore/default.nix b/pkgs/development/python-modules/bucketstore/default.nix
index a2f58cfcb09c..a0aa523f0c1e 100644
--- a/pkgs/development/python-modules/bucketstore/default.nix
+++ b/pkgs/development/python-modules/bucketstore/default.nix
@@ -19,11 +19,12 @@ buildPythonPackage rec {
     sha256 = "sha256-BtoyGqFbeBhGQeXnmeSfiuJLZtXFrK26WO0SDlAtKG4=";
   };
 
+  propagatedBuildInputs = [ boto3 ];
+
   checkInputs = [
     pytestCheckHook
     moto
   ];
-  propagatedBuildInputs = [ boto3 ];
 
   pythonImportsCheck = [
     "bucketstore"
