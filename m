From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.meilisearch: 0.25.0 -> 0.26.0
Date: Mon, 03 Apr 2023 18:36:56 +0000
Message-ID: <224506.patch.d2b00b0f5570@nixpkgs.nixlore.dev>
In-Reply-To: <224506@nixpkgs.nixlore.dev>
References: <224506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224506/commits/d2b00b0f55702aca18e65be77857adabf2c3553c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meilisearch/meilisearch-python/compare/refs/tags/v0.25.0...v0.26.0

Changelog: https://github.com/meilisearch/meilisearch-python/releases/tag/v0.26.0
---
 .../python-modules/meilisearch/default.nix            | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/meilisearch/default.nix b/pkgs/development/python-modules/meilisearch/default.nix
index c9abb3770151..c7167d902de5 100644
--- a/pkgs/development/python-modules/meilisearch/default.nix
+++ b/pkgs/development/python-modules/meilisearch/default.nix
@@ -3,13 +3,14 @@
 , camel-converter
 , fetchFromGitHub
 , pythonOlder
+, setuptools
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "meilisearch";
-  version = "0.25.0";
-  format = "setuptools";
+  version = "0.26.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -17,9 +18,13 @@ buildPythonPackage rec {
     owner = "meilisearch";
     repo = "meilisearch-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-tN6rjUozN+VqUAm4vHN3RDQoNmkPE49pSUl+zuei9lc=";
+    hash = "sha256-DhArrKIA9S/huO3QRjZNZ2xOpHybZgj6tIBKfRX6ZYg=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     camel-converter
     requests
