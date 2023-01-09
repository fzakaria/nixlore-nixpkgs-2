From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.pydantic: autoflake is only used at build time
Date: Mon, 09 Jan 2023 16:35:18 +0000
Message-ID: <209900.patch.588d78bba7be@nixpkgs.nixlore.dev>
In-Reply-To: <209900@nixpkgs.nixlore.dev>
References: <209900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209900/commits/588d78bba7beea93119ed99ecf2e996f2b4b9820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index e0f342f72217..7ccd400326ae 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage rec {
     cython
   ] ++ lib.optionals withDocs [
     # dependencies for building documentation
+    autoflake
     ansi2html
     markdown-include
     mdx-truly-sane-lists
@@ -67,7 +68,6 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    autoflake
     devtools
     email-validator
     pyupgrade
