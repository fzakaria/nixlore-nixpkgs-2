From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] b4: 0.8.0 -> 0.10.1; adopt
Date: Sun, 09 Oct 2022 17:26:59 +0000
Message-ID: <195263.patch.b3a4414dd40e@nixpkgs.nixlore.dev>
In-Reply-To: <195263@nixpkgs.nixlore.dev>
References: <195263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195263/commits/b3a4414dd40e00768db5a093cd4a0e52ca6006d6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/b4/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/b4/default.nix b/pkgs/development/tools/b4/default.nix
index ec5542e8f1a3..130d7f1d23af 100644
--- a/pkgs/development/tools/b4/default.nix
+++ b/pkgs/development/tools/b4/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "b4";
-  version = "0.8.0";
+  version = "0.10.1";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-fVHW27KIBT/GQ7hOx67qpVlOHLjHwdQcYl2XgCPTvoQ=";
+    sha256 = "zESWjmKz4DaiGg1VmbDlouTNm71YqIr1y9MCev72tEQ=";
   };
 
   # tests make dns requests and fails
@@ -17,12 +17,13 @@ python3Packages.buildPythonApplication rec {
     dnspython
     dkimpy
     patatt
+    git-filter-repo
   ];
 
   meta = with lib; {
     homepage = "https://git.kernel.org/pub/scm/utils/b4/b4.git/about";
     license = licenses.gpl2Only;
     description = "A helper utility to work with patches made available via a public-inbox archive";
-    maintainers = with maintainers; [ jb55 ];
+    maintainers = with maintainers; [ jb55 qyliss ];
   };
 }
