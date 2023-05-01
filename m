From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.invocations: add changelog to meta
Date: Mon, 01 May 2023 19:54:00 +0000
Message-ID: <229351.patch.c87e3dc91580@nixpkgs.nixlore.dev>
In-Reply-To: <229351@nixpkgs.nixlore.dev>
References: <229351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229351/commits/c87e3dc91580e28224111d9275f0d7040181876e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
- update postPatch section
---
 pkgs/development/python-modules/invocations/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/invocations/default.nix b/pkgs/development/python-modules/invocations/default.nix
index 3ee21163e56e..ee0c2f061731 100644
--- a/pkgs/development/python-modules/invocations/default.nix
+++ b/pkgs/development/python-modules/invocations/default.nix
@@ -3,6 +3,7 @@
 , blessings
 , fetchFromGitHub
 , invoke
+, pythonOlder
 , releases
 , semantic-version
 , tabulate
@@ -15,17 +16,18 @@ buildPythonPackage rec {
   version = "3.0.2";
   format = "setuptools";
 
+  disabled = pythonOlder "3.6";
+
   src = fetchFromGitHub {
     owner = "pyinvoke";
     repo = pname;
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-sXMxTOi0iCz7Zq0lXkpproUtkId5p/GCqP1TvgqYlME=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "semantic_version>=2.4,<2.7" "semantic_version" \
-      --replace "tabulate==0.7.5" "tabulate"
+      --replace "semantic_version>=2.4,<2.7" "semantic_version"
   '';
 
   propagatedBuildInputs = [
@@ -48,6 +50,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Common/best-practice Invoke tasks and collections";
     homepage = "https://invocations.readthedocs.io/";
+    changelog = "https://github.com/pyinvoke/invocations/blob/${version}/docs/changelog.rst";
     license = licenses.bsd2;
     maintainers = with maintainers; [ samuela ];
   };
