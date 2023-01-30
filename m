From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyisy: 3.0.12 -> 3.1.9
Date: Mon, 30 Jan 2023 10:44:07 +0000
Message-ID: <213548.patch.252574a7448b@nixpkgs.nixlore.dev>
In-Reply-To: <213548@nixpkgs.nixlore.dev>
References: <213548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213548/commits/252574a7448b75e57d67c055fa7b5cba6274e6fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/automicus/PyISY/compare/refs/tags/v3.0.12...3.1.9

Changelog: https://github.com/automicus/PyISY/releases/tag/v3.1.9
---
 .../python-modules/pyisy/default.nix           | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyisy/default.nix b/pkgs/development/python-modules/pyisy/default.nix
index d0f4437cddb3..e1a3d542581f 100644
--- a/pkgs/development/python-modules/pyisy/default.nix
+++ b/pkgs/development/python-modules/pyisy/default.nix
@@ -1,15 +1,17 @@
 { lib
+, aiohttp
 , buildPythonPackage
+, colorlog
 , fetchFromGitHub
-, requests
 , python-dateutil
-, aiohttp
 , pythonOlder
+, requests
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "pyisy";
-  version = "3.0.12";
+  version = "3.1.9";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,17 +20,23 @@ buildPythonPackage rec {
     owner = "automicus";
     repo = "PyISY";
     rev = "refs/tags/v${version}";
-    hash = "sha256-i9xC1Vijf/pU7WmRaosdEs5tPNos2hq3cGkT8MGM1Ro=";
+    hash = "sha256-X/flikSo0PKHz4iBw4AjhCwpTtt2P+1jrlTAanYgO1A=";
   };
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "setuptools-git-version" "" \
       --replace 'version_format="{tag}"' 'version="${version}"'
   '';
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     aiohttp
+    colorlog
     python-dateutil
     requests
   ];
