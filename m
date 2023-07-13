From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.allpairspy: move setuptools to nativeBuildInputs, fix cross compilation
Date: Thu, 13 Jul 2023 08:01:28 +0000
Message-ID: <243221.patch.3221ca8be04f@nixpkgs.nixlore.dev>
In-Reply-To: <243221@nixpkgs.nixlore.dev>
References: <243221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243221/commits/3221ca8be04f47d408c77b4f33c0fc84e61af798
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/allpairspy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/allpairspy/default.nix b/pkgs/development/python-modules/allpairspy/default.nix
index 351ff745373f..31bc1229e2ba 100644
--- a/pkgs/development/python-modules/allpairspy/default.nix
+++ b/pkgs/development/python-modules/allpairspy/default.nix
@@ -17,9 +17,12 @@ buildPythonPackage rec {
     hash = "sha256-0wzoQDHB7Tt80ZTlKrNxFutztsgUuin5D2eb80c4PBI=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
-    setuptools
   ];
 
   pythonImportsCheck = [
