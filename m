From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pynrrd: disable on older Python releases
Date: Fri, 29 Apr 2022 04:20:34 +0000
Message-ID: <170844.patch.20bd079b35e3@nixpkgs.nixlore.dev>
In-Reply-To: <170844@nixpkgs.nixlore.dev>
References: <170844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170844/commits/20bd079b35e3a20a55cb9b60432a9526f8a60256
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-add pythonImportsCheck
---
 pkgs/development/python-modules/pynrrd/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynrrd/default.nix b/pkgs/development/python-modules/pynrrd/default.nix
index 612e5075807b..91cff70bae35 100644
--- a/pkgs/development/python-modules/pynrrd/default.nix
+++ b/pkgs/development/python-modules/pynrrd/default.nix
@@ -2,20 +2,30 @@
 , buildPythonPackage
 , fetchFromGitHub
 , numpy
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pynrrd";
   version = "0.4.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "mhe";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-4UM2NAKWfsjxAoLQCFSPVKG5GukxqppywqvLM0V/dIs=";
+    hash = "sha256-4UM2NAKWfsjxAoLQCFSPVKG5GukxqppywqvLM0V/dIs=";
   };
 
-  propagatedBuildInputs = [ numpy ];
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "nrrd"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/mhe/pynrrd";
