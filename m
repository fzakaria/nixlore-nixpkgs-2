From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python310Packages.lsprotocol: switch to nativeCheckInputs
Date: Sat, 21 Jan 2023 10:32:56 +0000
Message-ID: <211901.patch.8220ac3380bb@nixpkgs.nixlore.dev>
In-Reply-To: <211901@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901/commits/8220ac3380bb3c505774e8b4886829ff63d05388
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lsprotocol/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lsprotocol/default.nix b/pkgs/development/python-modules/lsprotocol/default.nix
index 3b97c36a1804..e2dcd7bb9a74 100644
--- a/pkgs/development/python-modules/lsprotocol/default.nix
+++ b/pkgs/development/python-modules/lsprotocol/default.nix
@@ -35,10 +35,13 @@ buildPythonPackage rec {
     cattrs
   ];
 
+  nativeCheckInputs = [
+    pytest
+  ];
+
   checkInputs = [
     jsonschema
     pyhamcrest
-    pytest
   ];
 
   checkPhase = ''
@@ -55,8 +58,8 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    homepage = "https://github.com/microsoft/lsprotocol";
     description = "Python implementation of the Language Server Protocol";
+    homepage = "https://github.com/microsoft/lsprotocol";
     license = licenses.mit;
     maintainers = with maintainers; [ doronbehar fab ];
   };
