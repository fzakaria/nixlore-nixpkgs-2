From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.h11: add httpx to passthru.tests
Date: Mon, 12 Dec 2022 07:17:47 +0000
Message-ID: <205729.patch.790566000c7f@nixpkgs.nixlore.dev>
In-Reply-To: <205729@nixpkgs.nixlore.dev>
References: <205729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205729/commits/790566000c7f4c148f3cf294dddfc011c3b7dc03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h11/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/h11/default.nix b/pkgs/development/python-modules/h11/default.nix
index bb61c5310354..4f34ca2daafb 100644
--- a/pkgs/development/python-modules/h11/default.nix
+++ b/pkgs/development/python-modules/h11/default.nix
@@ -4,6 +4,7 @@
 , pytestCheckHook
 , pythonOlder
 , httpcore
+, httpx
 , wsproto
 }:
 
@@ -23,7 +24,7 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   passthru.tests = {
-    inherit httpcore wsproto;
+    inherit httpcore httpx wsproto;
   };
 
   meta = with lib; {
