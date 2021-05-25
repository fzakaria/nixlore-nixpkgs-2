From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.Nikola: disable failing test
Date: Tue, 25 May 2021 00:01:05 +0000
Message-ID: <124320.patch.c57d0a5432cc@nixpkgs.nixlore.dev>
In-Reply-To: <124320@nixpkgs.nixlore.dev>
References: <124320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124320/commits/c57d0a5432cc0b7998f2070124874512f8ac48c3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Nikola/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/Nikola/default.nix b/pkgs/development/python-modules/Nikola/default.nix
index 17a6e4d6a899..a5098eaabb05 100644
--- a/pkgs/development/python-modules/Nikola/default.nix
+++ b/pkgs/development/python-modules/Nikola/default.nix
@@ -95,8 +95,8 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
-    # AssertionError
-    "test_compiling_markdown"
+    "test_compiling_markdown" # AssertionError
+    "test_write_content_does_not_detroy_text" # https://github.com/getnikola/nikola/issues/3553
   ];
 
   pythonImportsCheck = [ "nikola" ];
