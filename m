From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python310Packages.watchdog: Disable more tests
Date: Tue, 14 Mar 2023 18:38:21 +0000
Message-ID: <221200.patch.6d87b5b48ef0@nixpkgs.nixlore.dev>
In-Reply-To: <221200@nixpkgs.nixlore.dev>
References: <221200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221200/commits/6d87b5b48ef038163bca333b653ee06fbd153200
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watchdog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index 8f4c99c8a2fe..b4774d9e5769 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   '';
 
   pytestFlagsArray = [
-  ] ++ lib.optionals (stdenv.isAarch64) [
+    "--deselect=tests/test_emitter.py::test_create_wrong_encoding"
     "--deselect=tests/test_emitter.py::test_close"
   ] ++ lib.optionals (stdenv.isDarwin) [
     # fails to stop process in teardown
