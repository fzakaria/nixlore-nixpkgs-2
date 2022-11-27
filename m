From: "Lein Matsumaru" <appleprincess@appleprincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modeled: fix build
Date: Sun, 27 Nov 2022 13:26:50 +0000
Message-ID: <203260.patch.a21648af6677@nixpkgs.nixlore.dev>
In-Reply-To: <203260@nixpkgs.nixlore.dev>
References: <203260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203260/commits/a21648af667729fe3f8c905a9263e5da033c22e3
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/modeled/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/modeled/default.nix b/pkgs/development/python-modules/modeled/default.nix
index dc50ea3141e3..09b996b37969 100644
--- a/pkgs/development/python-modules/modeled/default.nix
+++ b/pkgs/development/python-modules/modeled/default.nix
@@ -7,6 +7,7 @@
 , moretools
 , path
 , pytestCheckHook
+, pythonRemoveDepsHook
 }:
 
 buildPythonPackage rec {
@@ -21,8 +22,14 @@ buildPythonPackage rec {
 
   buildInputs = [ zetup ];
 
+  nativeBuildInputs = [ pythonRemoveDepsHook ];
+
   propagatedBuildInputs = [ six moretools path ];
 
+  pythonRemoveDeps = [
+    "pyth.py" # Renamed to path
+  ];
+
   checkInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "modeled" ];
