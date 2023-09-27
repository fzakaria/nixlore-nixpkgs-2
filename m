From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.pyjnius: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:30 +0000
Message-ID: <257527.patch.cfad446aa030@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/cfad446aa0305dafb80b69b202a925fdc1598dae
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjnius/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyjnius/default.nix b/pkgs/development/python-modules/pyjnius/default.nix
index 292c5f1c116a..b3139d916c9a 100644
--- a/pkgs/development/python-modules/pyjnius/default.nix
+++ b/pkgs/development/python-modules/pyjnius/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, setuptools
 , cython
 , fetchPypi
 , jdk
@@ -23,6 +24,10 @@ buildPythonPackage rec {
     cython
   ];
 
+  propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
+  ];
+
   pythonImportsCheck = [
     "jnius"
   ];
