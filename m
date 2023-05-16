From: "Tomas Kala" <tomas.kala@blindspot.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-secretsmanager-caching: fix missing setuptools at runtime
Date: Tue, 16 May 2023 14:23:28 +0000
Message-ID: <232248.patch.e035bf06c5cc@nixpkgs.nixlore.dev>
In-Reply-To: <232248@nixpkgs.nixlore.dev>
References: <232248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232248/commits/e035bf06c5ccd65fe0c2b19bfacfb0d130db0858
X-GitHub-Login: tomaskala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aws-secretsmanager-caching/default.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix b/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
index 95343fbf373d..7e54c030bf1e 100644
--- a/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
+++ b/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
+, setuptools
 , setuptools-scm
 , botocore
 , pytestCheckHook
@@ -25,6 +26,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     botocore
+    setuptools  # Needs pkg_resources at runtime.
   ];
 
   patches = [
