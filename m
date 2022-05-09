From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Mon, 09 May 2022 09:40:46 +0000
Message-ID: <172155.patch.e9762099b322@nixpkgs.nixlore.dev>
In-Reply-To: <172155@nixpkgs.nixlore.dev>
References: <172155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172155/commits/e9762099b32294ff080d125adcadf37dbaf5de53
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sanic/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index a76f7b726816..228bf2a56241 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -125,8 +125,8 @@ buildPythonPackage rec {
     "test_raw_headers"
     # noisy_exceptions sometimes missing from sanic stdout
     "test_noisy_exceptions"
-    # test fail on aarch64
   ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+    # test fail on aarch64
     "test_tls_wrong_options"
     "test_cookie_expires"
     "test_gunicorn_worker"
@@ -134,7 +134,6 @@ buildPythonPackage rec {
     "test_gunicorn_worker_with_logs"
   ];
 
-
   disabledTestPaths = [
     # unable to create async loop
     "test_app.py"
