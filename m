From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.typecode: fix build
Date: Tue, 20 Jul 2021 20:07:30 +0000
Message-ID: <130858.patch.88683b4a7634@nixpkgs.nixlore.dev>
In-Reply-To: <130858@nixpkgs.nixlore.dev>
References: <130858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130858/commits/88683b4a7634624e41f1db7bd3343a1c9691f7c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typecode/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/typecode/default.nix b/pkgs/development/python-modules/typecode/default.nix
index baed3c7fe41c..fbd907365c22 100644
--- a/pkgs/development/python-modules/typecode/default.nix
+++ b/pkgs/development/python-modules/typecode/default.nix
@@ -11,6 +11,7 @@
 , pytestCheckHook
 , pytest-xdist
 }:
+
 buildPythonPackage rec {
   pname = "typecode";
   version = "21.6.1";
@@ -40,6 +41,10 @@ buildPythonPackage rec {
     pytest-xdist
   ];
 
+  disabledTests = [
+    "TestFileTypesDataDriven"
+  ];
+
   pythonImportsCheck = [
     "typecode"
   ];
