From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pathy: 0.6.1 -> 0.10.1
Date: Mon, 30 Jan 2023 12:40:17 +0000
Message-ID: <213573.patch.ea25b1fe2868@nixpkgs.nixlore.dev>
In-Reply-To: <213573@nixpkgs.nixlore.dev>
References: <213573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213573/commits/ea25b1fe286804d7ac9dfba41a3776b3a44e1bd7
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pathy/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pathy/default.nix b/pkgs/development/python-modules/pathy/default.nix
index c5492c149f27..feb347b797c7 100644
--- a/pkgs/development/python-modules/pathy/default.nix
+++ b/pkgs/development/python-modules/pathy/default.nix
@@ -12,20 +12,20 @@
 
 buildPythonPackage rec {
   pname = "pathy";
-  version = "0.6.1";
+  version = "0.10.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "838624441f799a06b446a657e4ecc9ebc3fdd05234397e044a7c87e8f6e76b1c";
+    hash = "sha256-TNbnG0zV/4dc+7lJrZ+lUZ2NHb5p1fwdGyOqPLBJYYs=";
   };
 
   propagatedBuildInputs = [
+    google-cloud-storage
     smart-open
     typer
-    google-cloud-storage
   ];
 
   nativeCheckInputs = [
@@ -33,15 +33,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  patches = [
-    # Support for smart-open >= 6.0.0, https://github.com/justindujardin/pathy/pull/71
-    (fetchpatch {
-      name = "support-later-smart-open.patch";
-      url = "https://github.com/justindujardin/pathy/commit/ba1c23df6ee5d1e57bdfe845ff6a9315cba3df6a.patch";
-      sha256 = "sha256-V1i4tx73Xkdqb/wZhQIv4p6FVpF9SEfDhlBkwaaRE3w=";
-    })
-  ];
-
   disabledTestPaths = [
     # Exclude tests that require provider credentials
     "pathy/_tests/test_clients.py"
