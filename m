From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.clickhouse-connect: use `disabledTestPaths` instead of `pytestFlagsArray` for disabling whole test directories
Date: Sun, 30 Jul 2023 10:10:33 +0000
Message-ID: <246170.patch.3d283d42a27e@nixpkgs.nixlore.dev>
In-Reply-To: <246170@nixpkgs.nixlore.dev>
References: <246170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246170/commits/3d283d42a27e63b358d463f7fb5b820d4603126f
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickhouse-connect/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clickhouse-connect/default.nix b/pkgs/development/python-modules/clickhouse-connect/default.nix
index 1a99fae75076..64135775a462 100644
--- a/pkgs/development/python-modules/clickhouse-connect/default.nix
+++ b/pkgs/development/python-modules/clickhouse-connect/default.nix
@@ -54,9 +54,9 @@ buildPythonPackage rec {
     ++ passthru.optional-dependencies.numpy;
 
   # these tests require a running clickhouse instance
-  pytestFlagsArray = [
-    "--deselect=tests/integration_tests"
-    "--deselect=tests/tls"
+  disabledTestPaths = [
+    "tests/integration_tests"
+    "tests/tls"
   ];
 
   pythonImportsCheck = [
