From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.psycopg: disable timing sensitive information
Date: Tue, 31 Jan 2023 14:15:34 +0000
Message-ID: <213786.patch.01c2632eccf3@nixpkgs.nixlore.dev>
In-Reply-To: <213786@nixpkgs.nixlore.dev>
References: <213786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213786/commits/01c2632eccf316c6003495f76de165fd52ac8a52
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psycopg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 7138c8aa1c5d..fdfa54097b7f 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -181,6 +181,8 @@ buildPythonPackage rec {
     # don't depend on mypy for tests
     "test_version"
     "test_package_version"
+    # timing sensitive
+    "test_first_task_rescheduling"
   ] ++ lib.optionals (stdenv.isDarwin) [
     # racy test
     "test_sched"
