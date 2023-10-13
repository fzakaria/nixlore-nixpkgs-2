From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python311Packages.devpi-common: refactor
Date: Fri, 13 Oct 2023 13:47:17 +0000
Message-ID: <260895.patch.714700490f05@nixpkgs.nixlore.dev>
In-Reply-To: <260895@nixpkgs.nixlore.dev>
References: <260895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260895/commits/714700490f05ea6e524ad7143f6b80cdf38b841c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add meta.changelog
- use a new parameter for pyproject
- add pythonImportsCheck
---
 .../python-modules/devpi-common/default.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 0a05e0843587..49f4c004f19f 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -1,4 +1,5 @@
 { lib, buildPythonPackage, fetchPypi
+, setuptools
 , requests
 , py
 , pytestCheckHook
@@ -8,6 +9,7 @@
 buildPythonPackage rec {
   pname = "devpi-common";
   version = "3.7.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -18,6 +20,9 @@ buildPythonPackage rec {
     substituteInPlace tox.ini \
       --replace "--flake8" ""
   '';
+  nativeBuildInputs = [
+    setuptools
+  ];
 
   propagatedBuildInputs = [
     requests
@@ -30,9 +35,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "devpi_common"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/devpi/devpi";
     description = "Utilities jointly used by devpi-server and devpi-client";
+    changelog = "https://github.com/devpi/devpi/blob/common-${version}/common/CHANGELOG";
     license = licenses.mit;
     maintainers = with maintainers; [ lewo makefu ];
     # It fails to build because it depends on packaging <22 while we
