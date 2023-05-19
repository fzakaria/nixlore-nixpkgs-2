From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gmpy: disable
Date: Fri, 19 May 2023 03:24:56 +0000
Message-ID: <232742.patch.985286d4a763@nixpkgs.nixlore.dev>
In-Reply-To: <232742@nixpkgs.nixlore.dev>
References: <232742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232742/commits/985286d4a763cdecf02967382fb4a303728bbdc8
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmpy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gmpy/default.nix b/pkgs/development/python-modules/gmpy/default.nix
index c0522587724a..9a2957fa23d7 100644
--- a/pkgs/development/python-modules/gmpy/default.nix
+++ b/pkgs/development/python-modules/gmpy/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, fetchurl, isPyPy, gmp } :
+{ buildPythonPackage, fetchurl, isPyPy, gmp, pythonAtLeast } :
 
 let
   pname = "gmpy";
@@ -8,7 +8,10 @@ in
 buildPythonPackage {
   inherit pname version;
 
-  disabled = isPyPy;
+  # Python 3.11 has finally made changes to its C API for which gmpy 1.17,
+  # published in 2013, would require patching. It seems unlikely that any
+  # patches will be forthcoming.
+  disabled = isPyPy || pythonAtLeast "3.11";
 
   src = fetchurl {
     url = "mirror://pypi/g/gmpy/${pname}-${version}.zip";
