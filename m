From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pyvisa: disable on older Python releases
Date: Thu, 12 May 2022 17:02:00 +0000
Message-ID: <172721.patch.6d3531202973@nixpkgs.nixlore.dev>
In-Reply-To: <172721@nixpkgs.nixlore.dev>
References: <172721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172721/commits/6d3531202973a107bc87fb02043b01e441b5256e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 pkgs/development/python-modules/pyvisa/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyvisa/default.nix b/pkgs/development/python-modules/pyvisa/default.nix
index 3fb0bbd51cec..ed2306c5ee89 100644
--- a/pkgs/development/python-modules/pyvisa/default.nix
+++ b/pkgs/development/python-modules/pyvisa/default.nix
@@ -10,6 +10,9 @@
 buildPythonPackage rec {
   pname = "pyvisa";
   version = "1.12.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "pyvisa";
@@ -18,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-2khTfj0RRna9YDPOs5kQHHhkeMwv3kTtGyDBYnu+Yhw=";
   };
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -36,9 +41,9 @@ buildPythonPackage rec {
     "test_visa_info"
   ];
 
-  postConfigure = ''
-    export SETUPTOOLS_SCM_PRETEND_VERSION="v${version}"
-  '';
+  pythonImportsCheck = [
+    "pyvisa"
+  ];
 
   meta = with lib; {
     description = "Python package for support of the Virtual Instrument Software Architecture (VISA)";
