From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jiwer: fix build
Date: Thu, 06 Apr 2023 06:39:57 +0000
Message-ID: <224953.patch.c6f3fef2971d@nixpkgs.nixlore.dev>
In-Reply-To: <224953@nixpkgs.nixlore.dev>
References: <224953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224953/commits/c6f3fef2971dfffea3a7d237b1b3298ff8571616
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jiwer/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jiwer/default.nix b/pkgs/development/python-modules/jiwer/default.nix
index 42c9192255f8..94d92579d7ab 100644
--- a/pkgs/development/python-modules/jiwer/default.nix
+++ b/pkgs/development/python-modules/jiwer/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
+, pythonRelaxDepsHook
 , rapidfuzz
 , click
 }:
@@ -20,6 +21,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -27,10 +29,14 @@ buildPythonPackage rec {
     click
   ];
 
+  pythonRelaxDeps = [
+    "rapidfuzz"
+  ];
+
   pythonImportsCheck = [ "jiwer" ];
 
   meta = with lib; {
-    description = "JiWER is a simple and fast python package to evaluate an automatic speech recognition system";
+    description = "A simple and fast python package to evaluate an automatic speech recognition system";
     homepage = "https://github.com/jitsi/jiwer";
     license = licenses.asl20;
     maintainers = with maintainers; [ GaetanLepage ];
