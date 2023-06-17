From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.python-utils: 3.5.2 -> 3.6.0
Date: Sat, 17 Jun 2023 01:43:15 +0000
Message-ID: <238180.patch.5850ef20c32e@nixpkgs.nixlore.dev>
In-Reply-To: <238180@nixpkgs.nixlore.dev>
References: <238180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238180/commits/5850ef20c32ebd2e95574f8274825be1a42150b9
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WoLpH/python-utils/compare/refs/tags/v3.5.2...v3.6.0

Changelog: https://github.com/wolph/python-utils/releases/tag/v3.6.0
---
 .../python-modules/python-utils/default.nix           | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-utils/default.nix b/pkgs/development/python-modules/python-utils/default.nix
index 35194318a2cb..6b367f9b82e3 100644
--- a/pkgs/development/python-modules/python-utils/default.nix
+++ b/pkgs/development/python-modules/python-utils/default.nix
@@ -6,20 +6,21 @@
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "python-utils";
-  version = "3.5.2";
+  version = "3.6.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "WoLpH";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-FFBWkq7ct4JWSTH4Ldg+pbG/BAiW33puB7lqFPBjptw=";
+    hash = "sha256-D4HmmXIiy1mOEE7lxy9ddeqMxR8l1+k8WgDFPeTVHUE=";
   };
 
   postPatch = ''
@@ -28,6 +29,10 @@ buildPythonPackage rec {
       -e '/--mypy/d'
   '';
 
+  propagatedBuildInputs = [
+    typing-extensions
+  ];
+
   passthru.optional-dependencies = {
     loguru = [
       loguru
