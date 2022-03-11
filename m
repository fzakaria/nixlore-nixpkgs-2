From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.httplib2: disable failing test
Date: Fri, 11 Mar 2022 20:55:08 +0000
Message-ID: <163703.patch.009c376005a8@nixpkgs.nixlore.dev>
In-Reply-To: <163703@nixpkgs.nixlore.dev>
References: <163703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163703/commits/009c376005a8409d381f60d177daae96948762a8
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httplib2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index 9a8a8853780a..42975298b5e4 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -55,6 +55,8 @@ buildPythonPackage rec {
   ] ++ lib.optionals (stdenv.isDarwin) [
     # fails with HTTP 408 Request Timeout, instead of expected 200 OK
     "test_timeout_subsequent"
+    # fails on aarch64-darwin with a connection reset by peer
+    "test_get_301_no_redirect"
   ];
 
   pytestFlagsArray = [
