From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] devpi-client: refactor
Date: Fri, 13 Oct 2023 13:47:21 +0000
Message-ID: <260895.patch.ebe58214bcde@nixpkgs.nixlore.dev>
In-Reply-To: <260895@nixpkgs.nixlore.dev>
References: <260895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260895/commits/ebe58214bcdea242994b23cf4e0e408c585c5adc
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use a new parameter for pyproject
- add pythonImportsCheck
---
 pkgs/development/tools/devpi-client/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
index 8f103fd62861..96d7ec5e50b4 100644
--- a/pkgs/development/tools/devpi-client/default.nix
+++ b/pkgs/development/tools/devpi-client/default.nix
@@ -9,8 +9,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "devpi-client";
   version = "6.0.3";
-
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -22,6 +21,10 @@ python3.pkgs.buildPythonApplication rec {
       --replace "--flake8" ""
   '';
 
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+  ];
+
   buildInputs = [
     glibcLocales
   ];
@@ -67,6 +70,10 @@ python3.pkgs.buildPythonApplication rec {
 
   __darwinAllowLocalNetworking = true;
 
+  pythonImportsCheck = [
+    "devpi"
+  ];
+
   meta = with lib; {
     description = "Client for devpi, a pypi index server and packaging meta tool";
     homepage = "http://doc.devpi.net";
