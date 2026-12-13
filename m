From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.psycopg: don't depend on pproxy
Date: Sun, 13 Dec 2026 21:53:06 +0000
Message-ID: <602064.patch.e50361a718de@nixpkgs.nixlore.dev>
In-Reply-To: <602064@nixpkgs.nixlore.dev>
References: <602064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602064/commits/e50361a718de3c87a3061011c458109b8cbee82b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213215306.BaOiRbZy-AG8helz19XyjM93dQbOnHT0-CYvCR9Y1JU@z>

---
 pkgs/development/python-modules/psycopg/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 7cd12a16d225..2a942984e2d4 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -26,7 +26,6 @@
 
   # tests
   anyio,
-  pproxy,
   pytestCheckHook,
   postgresql,
   postgresqlTestHook,
@@ -180,7 +179,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     anyio
-    pproxy
     pytestCheckHook
     postgresql
   ]
@@ -214,8 +212,9 @@ buildPythonPackage rec {
     "test_connect_error_multi_hosts_each_message_preserved"
     # Flaky, fails intermittently
     "test_break_attempts"
-    # ConnectionResetError: [Errno 104] Connection reset by peer
-    "test_wait_r"
+    # don't depend on unmaintained pproxy
+    "test_remote_closed"
+    "test_wait_remote_closed"
   ];
 
   disabledTestPaths = [
