From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aiodns: 3.0.0 -> 3.1.0
Date: Sun, 08 Oct 2023 07:18:59 +0000
Message-ID: <259707.patch.c8be23d6acf0@nixpkgs.nixlore.dev>
In-Reply-To: <259707@nixpkgs.nixlore.dev>
References: <259707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259707/commits/c8be23d6acf05827a34b36467176e3c9f036c1bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/saghul/aiodns/compare/refs/tags/v3.0.0...v3.1.0

Changelog: https://github.com/saghul/aiodns/releases/tag/v3.1.0
---
 .../python-modules/aiodns/default.nix          | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiodns/default.nix b/pkgs/development/python-modules/aiodns/default.nix
index a5cf035aa060..db8b195c6b7c 100644
--- a/pkgs/development/python-modules/aiodns/default.nix
+++ b/pkgs/development/python-modules/aiodns/default.nix
@@ -3,35 +3,37 @@
 , fetchFromGitHub
 , pycares
 , pythonOlder
-, typing
 }:
 
 buildPythonPackage rec {
   pname = "aiodns";
-  version = "3.0.0";
-  disabled = pythonOlder "3.6";
+  version = "3.1.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "saghul";
     repo = pname;
-    rev = "aiodns-${version}";
-    sha256 = "1i91a43gsq222r8212jn4m6bxc3fl04z1mf2h7s39nqywxkggvlp";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-dIr6ea4vkBwahmAgO54QnqD2Dfv43wBOIadrzx4Erns=";
   };
 
   propagatedBuildInputs = [
     pycares
-  ] ++ lib.optionals (pythonOlder "3.7") [
-    typing
   ];
 
   # Could not contact DNS servers
   doCheck = false;
 
-  pythonImportsCheck = [ "aiodns" ];
+  pythonImportsCheck = [
+    "aiodns"
+  ];
 
   meta = with lib; {
     description = "Simple DNS resolver for asyncio";
     homepage = "https://github.com/saghul/aiodns";
+    changelog = "https://github.com/saghul/aiodns/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
