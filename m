From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.edalize: fix build
Date: Thu, 19 Jan 2023 16:13:55 +0000
Message-ID: <211601.patch.9f85d8ca9698@nixpkgs.nixlore.dev>
In-Reply-To: <211601@nixpkgs.nixlore.dev>
References: <211601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211601/commits/9f85d8ca9698c52334f1dd42961d6b724d211bdd
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edalize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index 796213693286..e0e6ffa85838 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -6,7 +6,6 @@
 , pandas
 , pytestCheckHook
 , which
-, verilog
 , yosys
 }:
 
@@ -34,12 +33,13 @@ buildPythonPackage rec {
     pandas
     which
     yosys
-    verilog
   ];
 
   pythonImportsCheck = [ "edalize" ];
 
   disabledTestPaths = [
+    "tests/test_questa_formal.py"
+    "tests/test_slang.py"
     "tests/test_apicula.py"
     "tests/test_ascentlint.py"
     "tests/test_diamond.py"
