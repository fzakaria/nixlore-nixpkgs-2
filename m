From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.amarna: 0.1.2 -> 0.1.3
Date: Tue, 23 Aug 2022 06:31:43 +0000
Message-ID: <187965.patch.0ab186073d64@nixpkgs.nixlore.dev>
In-Reply-To: <187965@nixpkgs.nixlore.dev>
References: <187965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187965/commits/0ab186073d64025e74d1a6a1fabfe44bc579f79b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update meta
- disable on older Python releaes
---
 .../python-modules/amarna/default.nix         | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/amarna/default.nix b/pkgs/development/python-modules/amarna/default.nix
index 617afec140eb..aadf4d2665e5 100644
--- a/pkgs/development/python-modules/amarna/default.nix
+++ b/pkgs/development/python-modules/amarna/default.nix
@@ -4,30 +4,40 @@
 , lark
 , pydot
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "amarna";
-  version = "0.1.2";
+  version = "0.1.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "amarna";
     rev = "v${version}";
-    sha256 = "sha256-ohR6VJFIvUCMkppqdCV/kJwEmh1fP0QhfQfNu3RoMeU=";
+    hash = "sha256-cE7OhACLpRmbJWzMsGTidbbw9FOKBbz47LEJwTW6wck=";
   };
 
   propagatedBuildInputs = [
     lark
     pydot
   ];
-  checkInputs = [ pytestCheckHook ];
-  pythonImportsCheck = [ "amarna" ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "amarna"
+  ];
 
   meta = with lib; {
-    description = "Amarna is a static-analyzer and linter for the Cairo programming language.";
+    description = "Static-analyzer and linter for the Cairo programming language";
     homepage = "https://github.com/crytic/amarna";
-    license = licenses.agpl3;
+    license = licenses.agpl3Only;
     maintainers = with maintainers; [ raitobezarius ];
   };
 }
