From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lightning: 2.1.3 -> 2.2.0
Date: Mon, 19 Dec 2022 01:27:00 +0000
Message-ID: <206793.patch.4f53647749c6@nixpkgs.nixlore.dev>
In-Reply-To: <206793@nixpkgs.nixlore.dev>
References: <206793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206793/commits/4f53647749c6045c94f9e2af606fabbc39683caf
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/lightning/default.nix           | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/lightning/default.nix b/pkgs/development/libraries/lightning/default.nix
index 5f8c71fa6aa3..8bfd67d05822 100644
--- a/pkgs/development/libraries/lightning/default.nix
+++ b/pkgs/development/libraries/lightning/default.nix
@@ -1,32 +1,33 @@
-{ lib, stdenv, fetchurl, libopcodes }:
-
-with lib;
-stdenv.mkDerivation rec {
+{ lib
+, stdenv
+, fetchurl
+, libopcodes
+}:
 
+stdenv.mkDerivation (finalAttrs: {
   pname = "lightning";
-  version = "2.1.3";
+  version = "2.2.0";
 
   src = fetchurl {
-    url = "mirror://gnu/lightning/${pname}-${version}.tar.gz";
-    sha256 = "1jgxbq2cm51dzi3zhz38mmgwdcgs328mfl8iviw8dxn6dn36p1gd";
+    url = "mirror://gnu/lightning/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-TjmE/xzPC6MKmFIR1A/FwGsl8BTr3z2A0P49DIDdfA4=";
   };
 
   checkInputs = [ libopcodes ];
 
   doCheck = true;
 
-  meta = {
+  meta = with lib; {
     homepage = "https://www.gnu.org/software/lightning/";
     description = "Run-time code generation library";
     longDescription = ''
-      GNU lightning is a library that generates assembly language code
-      at run-time; it is very fast, making it ideal for Just-In-Time
-      compilers, and it abstracts over the target CPU, as it exposes
-      to the clients a standardized RISC instruction set inspired by
-      the MIPS and SPARC chips.
+      GNU lightning is a library that generates assembly language code at
+      run-time; it is very fast, making it ideal for Just-In-Time compilers, and
+      it abstracts over the target CPU, as it exposes to the clients a
+      standardized RISC instruction set inspired by the MIPS and SPARC chips.
     '';
-    maintainers = [ maintainers.AndersonTorres ];
+    maintainers = with maintainers; [ AndersonTorres ];
     license = licenses.lgpl3Plus;
-    platforms = lib.platforms.all;
+    platforms = platforms.unix;
   };
-}
+})
