From: "ran xiao" <ben.xiao@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.mlflow: fix build
Date: Thu, 04 May 2023 01:09:00 +0000
Message-ID: <229782.patch.91011996040e@nixpkgs.nixlore.dev>
In-Reply-To: <229782@nixpkgs.nixlore.dev>
References: <229782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229782/commits/91011996040e71228e58f4f0fc44b8582ddb6450
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 1da81bba8954..dc8dd1c7b600 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   # but not mlflow has a 'skinny' install option which does not require `shap`.
   nativeBuildInputs = [ pythonRelaxDepsHook ];
   pythonRemoveDeps = [ "shap" ];
-  pythonRelaxDeps = [ "pytz" ];
+  pythonRelaxDeps = [ "pytz" "pyarrow" ];
 
   propagatedBuildInputs = [
     alembic
