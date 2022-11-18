From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.h11: add last regression from httpcore and wsproto to passthru.tests
Date: Fri, 18 Nov 2022 06:03:59 +0000
Message-ID: <201733.patch.30eeef2e792e@nixpkgs.nixlore.dev>
In-Reply-To: <201733@nixpkgs.nixlore.dev>
References: <201733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201733/commits/30eeef2e792e7287727f9cc6a66e7bf4b17b287f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h11/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/h11/default.nix b/pkgs/development/python-modules/h11/default.nix
index 5e58310106ac..bb61c5310354 100644
--- a/pkgs/development/python-modules/h11/default.nix
+++ b/pkgs/development/python-modules/h11/default.nix
@@ -3,6 +3,8 @@
 , fetchPypi
 , pytestCheckHook
 , pythonOlder
+, httpcore
+, wsproto
 }:
 
 buildPythonPackage rec {
@@ -20,6 +22,10 @@ buildPythonPackage rec {
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
 
+  passthru.tests = {
+    inherit httpcore wsproto;
+  };
+
   meta = with lib; {
     description = "Pure-Python, bring-your-own-I/O implementation of HTTP/1.1";
     homepage = "https://github.com/python-hyper/h11";
