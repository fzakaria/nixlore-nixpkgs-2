From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.cyclonedx-python-lib: 3.1.5 -> 4.0.0
Date: Tue, 21 Mar 2023 09:08:03 +0000
Message-ID: <222318.patch.d4656dc8492f@nixpkgs.nixlore.dev>
In-Reply-To: <222318@nixpkgs.nixlore.dev>
References: <222318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222318/commits/d4656dc8492f2b2b7173660d57c438dc030cfc5d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CycloneDX/cyclonedx-python-lib/compare/refs/tags/v3.1.5...v4.0.0

Changelog: https://github.com/CycloneDX/cyclonedx-python-lib/releases/tag/v4.0.0
---
 .../cyclonedx-python-lib/default.nix               | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
index c2340dbced0e..7aa71368d13a 100644
--- a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
+++ b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
@@ -7,12 +7,14 @@
 , lxml
 , packageurl-python
 , poetry-core
+, py-serializable
 , pytestCheckHook
 , python
 , pythonOlder
+, pythonRelaxDepsHook
 , requirements-parser
-, sortedcontainers
 , setuptools
+, sortedcontainers
 , toml
 , types-setuptools
 , types-toml
@@ -21,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "cyclonedx-python-lib";
-  version = "3.1.5";
+  version = "4.0.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -30,16 +32,22 @@ buildPythonPackage rec {
     owner = "CycloneDX";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-4lA8OdmvQD94jTeDf+Iz7ZyEQ9fZzCxnXQG9Ir8FKhk=";
+    hash = "sha256-xXtUEunPYiuVh+1o4xoFutGstZ918ju5xK5zLvgbLHc=";
   };
 
+  pythonRelaxDeps = [
+    "py-serializable"
+  ];
+
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
     importlib-metadata
     packageurl-python
+    py-serializable
     requirements-parser
     setuptools
     sortedcontainers
