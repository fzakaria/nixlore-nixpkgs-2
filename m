From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] python310Packages.pyprosegur: 0.0.8 -> 0.0.9
Date: Thu, 04 May 2023 00:41:27 +0000
Message-ID: <229780.patch.80ffed01346b@nixpkgs.nixlore.dev>
In-Reply-To: <229780@nixpkgs.nixlore.dev>
References: <229780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229780/commits/80ffed01346b5c11690750c3eefba1c0fa757099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dgomes/pyprosegur/compare/refs/tags/0.0.8...0.0.9
---
 pkgs/development/python-modules/pyprosegur/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyprosegur/default.nix b/pkgs/development/python-modules/pyprosegur/default.nix
index a1167b83441c..4e456e7eef31 100644
--- a/pkgs/development/python-modules/pyprosegur/default.nix
+++ b/pkgs/development/python-modules/pyprosegur/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyprosegur";
-  version = "0.0.8";
+  version = "0.0.9";
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "dgomes";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-Spxzyn0gZ1TIHrtt7W0j6VwKnm2Km5vLGZZ//HINyBA=";
+    hash = "sha256-FTCQ2noxodFKN7qXdc7DG3Zt4j/pR6DeuWIs0GtGRy8=";
   };
 
   propagatedBuildInputs = [
@@ -30,7 +30,9 @@ buildPythonPackage rec {
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [ "pyprosegur" ];
+  pythonImportsCheck = [
+    "pyprosegur"
+  ];
 
   meta = with lib; {
     description = "Python module to communicate with Prosegur Residential Alarms";
