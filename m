From: "Yi Xu" <yi.xu@keeptruckin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Try doCheck = false
Date: Thu, 16 Jul 2020 23:22:54 +0000
Message-ID: <93310.patch.699a9407b5a5@nixpkgs.nixlore.dev>
In-Reply-To: <93310@nixpkgs.nixlore.dev>
References: <93310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93310/commits/699a9407b5a5b1a2c8f120a90e930009d0f0fb97
X-GitHub-Login: yixu34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kfp/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kfp/default.nix b/pkgs/development/python-modules/kfp/default.nix
index c4c8b8fc5cd4..83bd38a93fc7 100644
--- a/pkgs/development/python-modules/kfp/default.nix
+++ b/pkgs/development/python-modules/kfp/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, buildPythonPackage, fetchPypi, kfp-server-api, pyyaml, kubernetes, strip-hints, jsonschema
-, requests-toolbelt, cloudpickle, deprecated, click, tabulate, google_cloud_storage }:
+{ stdenv, buildPythonPackage, fetchPypi, fetchFromGitHub, kfp-server-api, pyyaml, kubernetes, strip-hints, jsonschema
+, requests-toolbelt, cloudpickle, deprecated, click, tabulate, google_cloud_storage, pytestCheckHook }:
 
 buildPythonPackage rec {
   pname = "kfp";
@@ -10,6 +10,18 @@ buildPythonPackage rec {
     sha256 = "184f90gajkljfw8i5f6spmz7ifzrb40z2dkgmwk0s3cij1bza9r9";
   };
 
+  #src = fetchFromGitHub {
+  #    owner = "kubeflow";
+  #    repo = "pipelines";
+  #    rev = "1.0.0";
+  #    sha256 = "1jlcz5qm6ll6bqiyqcpy32i8m0f5vj3ykhyybzz6c46lzk79cl34";
+  #};
+  doCheck = false;
+
+  #checkInputs = [
+  #    pytestCheckHook
+  #];
+
   propagatedBuildInputs = [
       kfp-server-api
       pyyaml
