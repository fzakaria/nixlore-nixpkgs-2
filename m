From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.meilisearch: 0.19.1 -> 0.23.0
Date: Sat, 10 Dec 2022 15:53:04 +0000
Message-ID: <205492.patch.2627d90bd4ba@nixpkgs.nixlore.dev>
In-Reply-To: <205492@nixpkgs.nixlore.dev>
References: <205492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205492/commits/2627d90bd4baeb204beedd023e932972bbc7bf67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meilisearch/meilisearch-python/compare/refs/tags/v0.19.1...v0.23.0

Changelog: https://github.com/meilisearch/meilisearch-python/releases/tag/v0.23.0
---
 pkgs/development/python-modules/meilisearch/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/meilisearch/default.nix b/pkgs/development/python-modules/meilisearch/default.nix
index f1263b620526..f418cfbe9f01 100644
--- a/pkgs/development/python-modules/meilisearch/default.nix
+++ b/pkgs/development/python-modules/meilisearch/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, camel-converter
 , fetchFromGitHub
 , pythonOlder
 , requests
@@ -7,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "meilisearch";
-  version = "0.19.1";
+  version = "0.23.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,12 +17,13 @@ buildPythonPackage rec {
     owner = "meilisearch";
     repo = "meilisearch-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-/z1UtZJE91dUHogXCbCv8nI8bd26HYVi1OzUV3sArJU=";
+    hash = "sha256-7TiXyuB2veNJtK6UmQg01O82r549aRmEa/DFzJtnQug=";
   };
 
   propagatedBuildInputs = [
+    camel-converter
     requests
-  ];
+  ] ++ camel-converter.optional-dependencies.pydantic;
 
   pythonImportsCheck = [
     "meilisearch"
