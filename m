From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pyinsteon: 1.2.0 -> 1.3.0
Date: Tue, 24 Jan 2023 14:26:37 +0000
Message-ID: <212436.patch.b57b8027ef99@nixpkgs.nixlore.dev>
In-Reply-To: <212436@nixpkgs.nixlore.dev>
References: <212436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212436/commits/b57b8027ef992e50fd3aa0ad174e608d639bfd91
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyinsteon/pyinsteon/releases/tag/1.3.0
---
 .../python-modules/pyinsteon/default.nix          | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyinsteon/default.nix b/pkgs/development/python-modules/pyinsteon/default.nix
index 6d37eb051e90..913a7a17f7c3 100644
--- a/pkgs/development/python-modules/pyinsteon/default.nix
+++ b/pkgs/development/python-modules/pyinsteon/default.nix
@@ -12,22 +12,28 @@
 , pytestCheckHook
 , pythonOlder
 , pyyaml
+, setuptools
+, voluptuous
 }:
 
 buildPythonPackage rec {
   pname = "pyinsteon";
-  version = "1.2.0";
-  format = "setuptools";
+  version = "1.3.0";
+  format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-PMjvic+K/m7beavlZvGhJcizSNCzLPZYLm3P2V9EPLs=";
+    hash = "sha256-yxWogOcZV0ZvV0a61YF47nqei+LGwD/Xz4QqNeJQtFA=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     aiofiles
     aiohttp
@@ -35,6 +41,7 @@ buildPythonPackage rec {
     pyserial
     pyserial-asyncio
     pyyaml
+    voluptuous
   ];
 
   nativeCheckInputs = [
