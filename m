From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pysiaalarm: 3.0.2 -> 3.1.1
Date: Fri, 28 Apr 2023 09:37:38 +0000
Message-ID: <228708.patch.73531df3b62b@nixpkgs.nixlore.dev>
In-Reply-To: <228708@nixpkgs.nixlore.dev>
References: <228708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228708/commits/73531df3b62bbead22370d67dbc469a10c5c727b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/eavanvalkenburg/pysiaalarm/releases/tag/v3.1.1
---
 pkgs/development/python-modules/pysiaalarm/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysiaalarm/default.nix b/pkgs/development/python-modules/pysiaalarm/default.nix
index 2ab7236c2c7c..6956aca6826d 100644
--- a/pkgs/development/python-modules/pysiaalarm/default.nix
+++ b/pkgs/development/python-modules/pysiaalarm/default.nix
@@ -8,17 +8,18 @@
 , pytest-asyncio
 , pytest-cases
 , pytestCheckHook
+, pytz
 }:
 
 buildPythonPackage rec {
   pname = "pysiaalarm";
-  version = "3.0.2";
+  version = "3.1.1";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-hS0OaafYjRdPVSCOHfb2zKp0tEOl1LyMJpwnpvsvALs=";
+    hash = "sha256-q42bsBeAwU9lt7wtYGFJv23UBND+aMXZJlSWyTfZDQE=";
   };
 
   postPatch = ''
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     dataclasses-json
     pycryptodome
+    pytz
   ];
 
   nativeCheckInputs = [
@@ -51,6 +53,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python package for creating a client that talks with SIA-based alarm systems";
     homepage = "https://github.com/eavanvalkenburg/pysiaalarm";
+    changelog = "https://github.com/eavanvalkenburg/pysiaalarm/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
   };
