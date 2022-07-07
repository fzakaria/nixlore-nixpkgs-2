From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.omnilogic: 0.4.6 -> 0.5.0
Date: Thu, 07 Jul 2022 21:55:49 +0000
Message-ID: <180597.patch.bfd9b6ebd438@nixpkgs.nixlore.dev>
In-Reply-To: <180597@nixpkgs.nixlore.dev>
References: <180597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180597/commits/bfd9b6ebd43893a9872098f9e6a14e7246faff0c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/omnilogic/default.nix           | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/omnilogic/default.nix b/pkgs/development/python-modules/omnilogic/default.nix
index 4f0157188190..343b65522cae 100644
--- a/pkgs/development/python-modules/omnilogic/default.nix
+++ b/pkgs/development/python-modules/omnilogic/default.nix
@@ -8,17 +8,16 @@
 
 buildPythonPackage rec {
   pname = "omnilogic";
-  version = "0.4.9";
-
-  disabled = pythonOlder "3.4";
-
+  version = "0.5.0";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "djtimca";
     repo = "omnilogic-api";
     rev = "refs/tags/${version}";
-    hash = "sha256-U+3FI/2qLuPayURP8V+SGuIQK14FWGOgJtpJnmsmulA=";
+    hash = "sha256-ySK2T5T+Qdq8nVQqluIARR89KmM1N3oD44oLydwcs7E=";
   };
 
   propagatedBuildInputs = [
@@ -28,7 +27,10 @@ buildPythonPackage rec {
 
   # Project has no tests
   doCheck = false;
-  pythonImportsCheck = [ "omnilogic" ];
+
+  pythonImportsCheck = [
+    "omnilogic"
+  ];
 
   meta = with lib; {
     description = "Python interface for the Hayward Omnilogic pool control system";
