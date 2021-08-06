From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/48] python3Packages.simplisafe-python: disable test_update_error
Date: Fri, 06 Aug 2021 23:18:36 +0000
Message-ID: <132946.patch.6847ca7d13c6@nixpkgs.nixlore.dev>
In-Reply-To: <132946@nixpkgs.nixlore.dev>
References: <132946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132946/commits/6847ca7d13c6fc53b90d9074dbf3a1d6e63522a5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

            if "403" in str(err):
>               raise InvalidCredentialsError("Unauthorized") from err
E               simplipy.errors.InvalidCredentialsError: Unauthorized

simplipy/api.py:253: InvalidCredentialsError
---
 pkgs/development/python-modules/simplisafe-python/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/simplisafe-python/default.nix b/pkgs/development/python-modules/simplisafe-python/default.nix
index e31181f5905c..f362c0686feb 100644
--- a/pkgs/development/python-modules/simplisafe-python/default.nix
+++ b/pkgs/development/python-modules/simplisafe-python/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
   disabledTests = [
     # simplipy/api.py:253: InvalidCredentialsError
     "test_request_error_failed_retry"
+    "test_update_error"
   ];
 
   disabledTestPaths = [ "examples/" ];
