From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/36] python3Packages.python-heatclient: Use buildPythonPackage
Date: Sun, 02 Oct 2022 16:54:00 +0000
Message-ID: <194100.patch.974f1ece20a6@nixpkgs.nixlore.dev>
In-Reply-To: <194100@nixpkgs.nixlore.dev>
References: <194100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194100/commits/974f1ece20a67a4bc5ae1e7d774833ac75888dd1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and expose as top-level attribute.
---
 pkgs/development/python-modules/python-heatclient/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                               | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
index c51c222dd6fa..df1fc0dc4597 100644
--- a/pkgs/development/python-modules/python-heatclient/default.nix
+++ b/pkgs/development/python-modules/python-heatclient/default.nix
@@ -1,6 +1,6 @@
 { lib
 , babel
-, buildPythonApplication
+, buildPythonPackage
 , cliff
 , fetchPypi
 , iso8601
@@ -20,7 +20,7 @@
 , testscenarios
 }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "python-heatclient";
   version = "3.1.0";
   format = "setuptools";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd1184d1f98b..c65f3321a4b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21178,6 +21178,7 @@ with pkgs;
   openslp = callPackage ../development/libraries/openslp {};
 
   openstackclient = with python3Packages; toPythonApplication python-openstackclient;
+  heatclient = with python3Packages; toPythonApplication python-heatclient;
 
   openvdb = callPackage ../development/libraries/openvdb {};
 
