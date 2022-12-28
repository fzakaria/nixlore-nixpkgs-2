From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.unearth: add changelog to meta
Date: Wed, 28 Dec 2022 21:17:34 +0000
Message-ID: <208155.patch.9bce3f4342ba@nixpkgs.nixlore.dev>
In-Reply-To: <208155@nixpkgs.nixlore.dev>
References: <208155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208155/commits/9bce3f4342babac9d4b276c78b3d0bab7bdd37ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 pkgs/development/python-modules/unearth/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
index 837146c96612..8ddd24470cb3 100644
--- a/pkgs/development/python-modules/unearth/default.nix
+++ b/pkgs/development/python-modules/unearth/default.nix
@@ -2,12 +2,10 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-
 , cached-property
 , packaging
 , pdm-pep517
 , requests
-
 , flask
 , pytest-httpserver
 , pytestCheckHook
@@ -19,6 +17,7 @@ buildPythonPackage rec {
   pname = "unearth";
   version = "0.7.0";
   format = "pyproject";
+
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
@@ -45,9 +44,14 @@ buildPythonPackage rec {
     trustme
   ];
 
+  pythonImportsCheck = [
+    "unearth"
+  ];
+
   meta = with lib; {
+    description = "A utility to fetch and download Python packages";
     homepage = "https://github.com/frostming/unearth";
-    description = "A utility to fetch and download python packages";
+    changelog = "https://github.com/frostming/unearth/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ betaboon ];
   };
