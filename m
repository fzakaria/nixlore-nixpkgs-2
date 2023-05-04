From: "Ran Xiao" <ben.xiao@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlflow-server: fix build
Date: Thu, 04 May 2023 10:25:18 +0000
Message-ID: <229870.patch.dcbb1a17775f@nixpkgs.nixlore.dev>
In-Reply-To: <229870@nixpkgs.nixlore.dev>
References: <229870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229870/commits/dcbb1a17775ffe64a5fc0c08310bc220efcd68f4
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mlflow-server/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
index 45dd6dd43ae3..e140eac00748 100644
--- a/pkgs/servers/mlflow-server/default.nix
+++ b/pkgs/servers/mlflow-server/default.nix
@@ -5,7 +5,6 @@ let
 in
 py.toPythonApplication
   (py.mlflow.overridePythonAttrs(old: rec {
-    pname = "mlflow-server";
 
     propagatedBuildInputs = old.propagatedBuildInputs ++ [
       py.boto3
