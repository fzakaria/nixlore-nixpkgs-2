From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyperion-py: 0.7.4 -> 0.7.5
Date: Sun, 06 Mar 2022 12:35:08 +0000
Message-ID: <162998.patch.d9da3d166f5b@nixpkgs.nixlore.dev>
In-Reply-To: <162998@nixpkgs.nixlore.dev>
References: <162998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162998/commits/d9da3d166f5bc02be04fd00cc5c754438191efbc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyperion-py/default.nix          | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/hyperion-py/default.nix b/pkgs/development/python-modules/hyperion-py/default.nix
index 719efb92d1da..9416aa71ebe5 100644
--- a/pkgs/development/python-modules/hyperion-py/default.nix
+++ b/pkgs/development/python-modules/hyperion-py/default.nix
@@ -2,24 +2,25 @@
 , aiohttp
 , buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
-, pythonOlder
 , poetry-core
 , pytest-aiohttp
 , pytest-asyncio
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "hyperion-py";
-  version = "0.7.4";
+  version = "0.7.5";
   disabled = pythonOlder "3.8";
+
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "dermotduffy";
     repo = pname;
     rev = "v${version}";
-    sha256 = "00x12ppmvlxs3qbdxq06wnzakvwm2m39qhmpp27qfpl137b0qqyj";
+    hash = "sha256-arcnpCQsRuiWCrAz/t4TCjTe8DRDtRuzYp8k7nnjGDk=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +47,9 @@ buildPythonPackage rec {
       --replace " --timeout=9 --cov=hyperion" ""
   '';
 
-  pythonImportsCheck = [ "hyperion" ];
+  pythonImportsCheck = [
+    "hyperion"
+  ];
 
   meta = with lib; {
     description = "Python package for Hyperion Ambient Lighting";
