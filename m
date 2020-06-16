From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.coveralls: 1.9.2 -> 2.0.0
Date: Tue, 16 Jun 2020 21:55:17 +0000
Message-ID: <90643.patch.11e024c7606b@nixpkgs.nixlore.dev>
In-Reply-To: <90643@nixpkgs.nixlore.dev>
References: <90643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90643/commits/11e024c7606baa100402dd92bdb22ae1dff107c1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops support for Python 2.
---
 pkgs/development/python-modules/coveralls/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/coveralls/default.nix b/pkgs/development/python-modules/coveralls/default.nix
index 96f3782ab8d0..5c60ea363a51 100644
--- a/pkgs/development/python-modules/coveralls/default.nix
+++ b/pkgs/development/python-modules/coveralls/default.nix
@@ -16,12 +16,13 @@
 buildPythonPackage rec {
   pname = "coveralls";
   name = "${pname}-python-${version}";
-  version = "1.9.2";
+  version = "2.0.0";
+  disabled = !isPy3k;
 
   # wanted by tests
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8e3315e8620bb6b3c6f3179a75f498e7179c93b3ddc440352404f941b1f70524";
+    sha256 = "1d82hs79vjpa6ydgqyhlb0kmywhpzsmwq5mk1lzx0lwhsknza4yj";
   };
 
   checkInputs = [
@@ -46,7 +47,7 @@ buildPythonPackage rec {
     coverage
     docopt
     requests
-  ] ++ lib.optional (!isPy3k) urllib3;
+  ];
 
   meta = {
     description = "Show coverage stats online via coveralls.io";
