From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.tidalapi: relax deps on requests
Date: Tue, 18 Jul 2023 01:34:58 +0000
Message-ID: <244085.patch.00a4fc31b972@nixpkgs.nixlore.dev>
In-Reply-To: <244085@nixpkgs.nixlore.dev>
References: <244085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244085/commits/00a4fc31b972c6faff84b88048c6d87775c49897
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tidalapi/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 87e84a43b916..6c60d44d8f37 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -1,7 +1,7 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchPypi
+, pythonRelaxDepsHook
 , python-dateutil
 , poetry-core
 , requests
@@ -19,6 +19,11 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "requests"
   ];
 
   propagatedBuildInputs = [
