From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.opensearch-py: 2.3.1 -> 2.3.2
Date: Wed, 11 Oct 2023 01:19:11 +0000
Message-ID: <260322.patch.a07ee3735ea1@nixpkgs.nixlore.dev>
In-Reply-To: <260322@nixpkgs.nixlore.dev>
References: <260322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260322/commits/a07ee3735ea1b11e952263ef479e4444498d44f5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/opensearch-project/opensearch-py/releases/tag/v2.3.2
---
 .../python-modules/opensearch-py/default.nix          | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opensearch-py/default.nix b/pkgs/development/python-modules/opensearch-py/default.nix
index f126651473b6..2a647f354a1b 100644
--- a/pkgs/development/python-modules/opensearch-py/default.nix
+++ b/pkgs/development/python-modules/opensearch-py/default.nix
@@ -9,21 +9,26 @@
 , pytestCheckHook
 , pyyaml
 , requests
+, setuptools
 , urllib3
 }:
 
 buildPythonPackage rec {
   pname = "opensearch-py";
-  version = "2.3.1";
-  format = "setuptools";
+  version = "2.3.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opensearch-project";
     repo = "opensearch-py";
     rev = "refs/tags/v${version}";
-    hash = "sha256-aM3N47GM5ABvkjP+SZ+Uvnoh6eTF6wvAPJ1xR10ohJg=";
+    hash = "sha256-MkrYCi/iz1OqqrwCZknfcZSEyZNPj+CZFiMycJQk+aQ=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     botocore
     certifi
