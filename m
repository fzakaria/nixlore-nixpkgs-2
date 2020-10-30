From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anyio: disable all socket-related tests on darwin
Date: Fri, 30 Oct 2020 22:42:33 +0000
Message-ID: <102193.patch.b51bc901f1b5@nixpkgs.nixlore.dev>
In-Reply-To: <102193@nixpkgs.nixlore.dev>
References: <102193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102193/commits/b51bc901f1b5a64c9a05df2d18c41d39ef65b66f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't work in their sandbox.
---
 pkgs/development/python-modules/anyio/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 516b8520f00e..f79bf23896fd 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
@@ -45,6 +46,9 @@ buildPythonPackage rec {
   pytestFlagsArray = [
     # lots of DNS lookups
     "--ignore=tests/test_sockets.py"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # darwin sandboxing limitations
+    "--ignore=tests/streams/test_tls.py"
   ];
 
   pythonImportsCheck = [ "anyio" ];
