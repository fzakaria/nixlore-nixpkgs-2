From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.pysqueezebox: enable import check
Date: Sun, 30 Aug 2020 18:59:02 +0000
Message-ID: <96689.patch.334cb5fb9a62@nixpkgs.nixlore.dev>
In-Reply-To: <96689@nixpkgs.nixlore.dev>
References: <96689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96689/commits/334cb5fb9a625d1f3453ddcf9882ab8fe8191181
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysqueezebox/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
index faff433af3b0..33149e99e92f 100644
--- a/pkgs/development/python-modules/pysqueezebox/default.nix
+++ b/pkgs/development/python-modules/pysqueezebox/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchPypi, buildPythonPackage, pythonOlder }:
+{ stdenv, fetchPypi, buildPythonPackage, pythonOlder, aiohttp }:
 
 buildPythonPackage rec {
   pname = "pysqueezebox";
@@ -10,7 +10,13 @@ buildPythonPackage rec {
     sha256 = "02d73e98314a63a38c314d40942a0b098fb59d2f08ac39b2627cfa73f785cf0d";
   };
 
+  propagatedBuildInputs = [
+    aiohttp
+  ];
+
+  # No tests in the Pypi distribution
   doCheck = false;
+  pythonImportsCheck = [ "pysqueezebox" ];
 
   meta = with stdenv.lib; {
     description = "Asynchronous library to control Logitech Media Server";
