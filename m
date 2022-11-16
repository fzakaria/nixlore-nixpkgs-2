From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python310Packages.repeated-test: add pythonImportsCheck
Date: Wed, 16 Nov 2022 07:42:27 +0000
Message-ID: <201459.patch.056796ea9bd8@nixpkgs.nixlore.dev>
In-Reply-To: <201459@nixpkgs.nixlore.dev>
References: <201459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201459/commits/056796ea9bd879d04d1dcc090d19e93db2519cd1
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/repeated-test/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/repeated-test/default.nix b/pkgs/development/python-modules/repeated-test/default.nix
index 0b50cde1f0b1..bd8d8d765a09 100644
--- a/pkgs/development/python-modules/repeated-test/default.nix
+++ b/pkgs/development/python-modules/repeated-test/default.nix
@@ -32,9 +32,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "repeated_test"
+  ];
+
   meta = with lib; {
-    description = "A quick unittest-compatible framework for repeating a test function over many fixtures";
+    description = "Unittest-compatible framework for repeating a test function over many fixtures";
     homepage = "https://github.com/epsy/repeated_test";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
 }
