From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.markdown-it-py: Pass py into checkInputs
Date: Thu, 05 Jan 2023 15:15:39 +0000
Message-ID: <209180.patch.f5c98592d0ff@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180/commits/f5c98592d0ffd318a59ac30c2915601c495c2149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and disable benchmark tests.
---
 pkgs/development/python-modules/markdown-it-py/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
index d408c0071003..afbe7b18d893 100644
--- a/pkgs/development/python-modules/markdown-it-py/default.nix
+++ b/pkgs/development/python-modules/markdown-it-py/default.nix
@@ -6,6 +6,7 @@
 , linkify-it-py
 , mdurl
 , psutil
+, py
 , pytest-benchmark
 , pytest-regressions
 , pytestCheckHook
@@ -41,11 +42,16 @@ buildPythonPackage rec {
 
   checkInputs = [
     psutil
+    py
     pytest-benchmark
     pytest-regressions
     pytestCheckHook
   ];
 
+  pytestFlagsArray = [
+    "--benchmark-skip"
+  ];
+
   pythonImportsCheck = [
     "markdown_it"
   ];
