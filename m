From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.bitarray: mark broken on aarch64
Date: Fri, 23 Apr 2021 16:50:27 +0000
Message-ID: <120358.patch.8d6f697b5b38@nixpkgs.nixlore.dev>
In-Reply-To: <120358@nixpkgs.nixlore.dev>
References: <120358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120358/commits/8d6f697b5b380897962cf54dd48ecde7dae0d972
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests fail.
---
 pkgs/development/python-modules/bitarray/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bitarray/default.nix b/pkgs/development/python-modules/bitarray/default.nix
index dc09aa2c6bcb..32796484a03c 100644
--- a/pkgs/development/python-modules/bitarray/default.nix
+++ b/pkgs/development/python-modules/bitarray/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi, stdenv }:
 
 buildPythonPackage rec {
   pname = "bitarray";
@@ -17,5 +17,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/ilanschnell/bitarray/blob/master/CHANGE_LOG";
     license = licenses.psfl;
     maintainers = [ maintainers.bhipple ];
+    # tests (test_explicit, test_hex2ba, test_hex2ba_errors, test_round_trip) fail
+    broken = stdenv.isAarch64;
   };
 }
