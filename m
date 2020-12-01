From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] gmpy2: 2.1a4 -> 2.1.0b5
Date: Tue, 01 Dec 2020 20:25:29 +0000
Message-ID: <105615.patch.e1998b1c5cf8@nixpkgs.nixlore.dev>
In-Reply-To: <105615@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615/commits/e1998b1c5cf8e43cb7f4bcbf6b64a326fb0831c8
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmpy2/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/gmpy2/default.nix b/pkgs/development/python-modules/gmpy2/default.nix
index 1f7975abe5c1..cfc481a90afb 100644
--- a/pkgs/development/python-modules/gmpy2/default.nix
+++ b/pkgs/development/python-modules/gmpy2/default.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "gmpy2";
-  version = "2.1a4";
+  version = "2.1.0b5";
 in
 
 buildPythonPackage {
@@ -22,20 +22,9 @@ buildPythonPackage {
     owner = "aleaxit";
     repo = "gmpy";
     rev = "gmpy2-${version}";
-    sha256 = "1wg4w4q2l7n26ksrdh4rwqmifgfm32n7x29cgdvmmbv5lmilb5hz";
+    sha256 = "1mqzyp7qwqqyk6jbicgx22svdy2106xwhmhfvdf0vpnmwswcxclb";
   };
 
-  patches = [
-    # Backport of two bugfixes (including a segfault):
-    # https://github.com/aleaxit/gmpy/pull/217
-    # https://github.com/aleaxit/gmpy/pull/218
-    (fetchpatch {
-      name = "bugfixes.patch";
-      url = "https://git.sagemath.org/sage.git/plain/build/pkgs/gmpy2/patches/PR217_PR218_conversion_methods.patch?id=b7fbb9a4dac5d6882f6b83a57447dd79ecafb84c";
-      sha256 = "1x3gwvqac36k4ypclxq37fcvi6p790k4xdpm2bj2b3xsvjb80ycz";
-    })
-  ];
-
   buildInputs = [ gmp mpfr libmpc ];
 
   meta = with stdenv.lib; {
