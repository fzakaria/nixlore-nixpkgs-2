From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.gcsfs: 2023.4.0 -> 2023.6.0
Date: Mon, 14 Aug 2023 09:36:13 +0000
Message-ID: <249085.patch.0343548d3b3f@nixpkgs.nixlore.dev>
In-Reply-To: <249085@nixpkgs.nixlore.dev>
References: <249085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249085/commits/0343548d3b3f629aec9471d8277fcd7685ee2887
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fsspec/gcsfs/raw/2023.6.0/docs/source/changelog.rst
---
 pkgs/development/python-modules/gcsfs/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
index 04af8e58ef79..e08dab144e58 100644
--- a/pkgs/development/python-modules/gcsfs/default.nix
+++ b/pkgs/development/python-modules/gcsfs/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "gcsfs";
-  version = "2023.4.0";
+  version = "2023.6.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "fsspec";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-FHS+g0SuYH9OPiE/+p2SHrsWfzBQ82GM6hTph8koh+o=";
+    hash = "sha256-RwJaOkvO1nfXi/poqN+9pSEaf9xGcQ8nnekoAG0BCeE=";
   };
 
   propagatedBuildInputs = [
@@ -57,6 +57,11 @@ buildPythonPackage rec {
     "gcsfs/tests/test_retry.py"
   ];
 
+  disabledTests = [
+    # Test requires network access
+    "test_credentials_from_raw_token"
+  ];
+
   pytestFlagsArray = [
     "-x"
   ];
