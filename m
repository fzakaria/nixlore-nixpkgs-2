From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mlflow: unbreak
Date: Wed, 12 Apr 2023 14:50:06 +0000
Message-ID: <225899.patch.fe22c818c2a0@nixpkgs.nixlore.dev>
In-Reply-To: <225899@nixpkgs.nixlore.dev>
References: <225899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225899/commits/fe22c818c2a062fd96bb7b74cf32b58848d889f6
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add and jailbreak missing `pytz` dependency
---
 pkgs/development/python-modules/mlflow/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 1f3c22dc8138..c165f80ac30f 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -24,6 +24,7 @@
 , pythonOlder
 , pythonRelaxDepsHook
 , pyarrow
+, pytz
 , pyyaml
 , querystring_parser
 , requests
@@ -52,6 +53,7 @@ buildPythonPackage rec {
   # but not mlflow has a 'skinny' install option which does not require `shap`.
   nativeBuildInputs = [ pythonRelaxDepsHook ];
   pythonRemoveDeps = [ "shap" ];
+  pythonRelaxDeps = [ "pytz" ];
 
   propagatedBuildInputs = [
     alembic
@@ -74,6 +76,7 @@ buildPythonPackage rec {
     protobuf
     python-dateutil
     pyarrow
+    pytz
     pyyaml
     querystring_parser
     requests
