From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.sagemaker: 2.126.0 -> 2.135.1
Date: Wed, 01 Mar 2023 11:49:00 +0000
Message-ID: <218981.patch.6e7cd79c2fec@nixpkgs.nixlore.dev>
In-Reply-To: <218981@nixpkgs.nixlore.dev>
References: <218981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218981/commits/6e7cd79c2fec944aeefd4d27b841dd4819bf63f6
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/aws/sagemaker-python-sdk/releases/tag/v2.135.1
Diff: https://github.com/aws/sagemaker-python-sdk/releases/tag/v2.135.1
---
 pkgs/development/python-modules/sagemaker/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
index cac3e0fc4049..324839b04515 100644
--- a/pkgs/development/python-modules/sagemaker/default.nix
+++ b/pkgs/development/python-modules/sagemaker/default.nix
@@ -14,20 +14,26 @@
 , pathos
 , packaging
 , pythonOlder
+, schema
 }:
 
 buildPythonPackage rec {
   pname = "sagemaker";
-  version = "2.126.0";
+  version = "2.135.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wuU53FmrtAY8E08Q+W4OhBoBQ8kks3LjJiR7kxlbfAg=";
+    hash = "sha256:6688eef08ca8be1cc5f944d21ba81cd06dc78fbcfebbbb4ea780050e2644e02b";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "importlib-metadata>=1.4.0,<5.0" "importlib-metadata"
+  '';
+
   nativeBuildInputs = [ pythonRelaxDepsHook ];
   pythonRelaxDeps = [
     # FIXME: Remove when >= 2.111.0
@@ -47,6 +53,7 @@ buildPythonPackage rec {
     protobuf3-to-dict
     smdebug-rulesconfig
     pandas
+    schema
   ];
 
   postFixup = ''
