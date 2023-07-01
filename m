From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.appthreat-vulnerability-db: 5.1.4 -> 5.2.0
Date: Sat, 01 Jul 2023 10:21:13 +0000
Message-ID: <240889.patch.1453f8720965@nixpkgs.nixlore.dev>
In-Reply-To: <240889@nixpkgs.nixlore.dev>
References: <240889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240889/commits/1453f87209654fc128fc48d970f2a556c607537d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AppThreat/vulnerability-db/compare/refs/tags/v5.1.4...v5.2.0

Changelog: https://github.com/AppThreat/vulnerability-db/releases/tag/v5.2.0
---
 .../appthreat-vulnerability-db/default.nix            | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index eb1a5bdf50aa..0a2dd009f6a4 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -11,13 +11,14 @@
 , pythonOlder
 , pythonRelaxDepsHook
 , semver
+, setuptools
 , tabulate
 }:
 
 buildPythonPackage rec {
   pname = "appthreat-vulnerability-db";
-  version = "5.1.4";
-  format = "setuptools";
+  version = "5.2.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -25,15 +26,12 @@ buildPythonPackage rec {
     owner = "AppThreat";
     repo = "vulnerability-db";
     rev = "refs/tags/v${version}";
-    hash = "sha256-IOQyQ78u9Pr27UKchjSqzCl47UajknI8MYZZy2DheSk=";
+    hash = "sha256-OtaoyqYRsZVoWezrTAy3zROyNeRLbZmCT+z7YCwf9Ow=";
   };
 
   postPatch = ''
     substituteInPlace pytest.ini \
       --replace " --cov-append --cov-report term --cov vdb" ""
-    # https://github.com/AppThreat/vulnerability-db/pull/48
-    substituteInPlace vdb/lib/utils.py \
-      --replace "isvalid(" "is_valid("
   '';
 
   pythonRelaxDeps = [
@@ -42,6 +40,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     pythonRelaxDepsHook
+    setuptools
   ];
 
   propagatedBuildInputs = [
