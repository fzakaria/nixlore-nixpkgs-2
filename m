From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtasn1: add some key reverse dependencies to passthru.tests
Date: Wed, 26 Oct 2022 22:40:47 +0000
Message-ID: <197984.patch.dba9ba50d826@nixpkgs.nixlore.dev>
In-Reply-To: <197984@nixpkgs.nixlore.dev>
References: <197984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197984/commits/dba9ba50d826c03c956454b0112732e40c212a71
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtasn1/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libtasn1/default.nix b/pkgs/development/libraries/libtasn1/default.nix
index 2c66c2b56ed1..a0b9cebef4d7 100644
--- a/pkgs/development/libraries/libtasn1/default.nix
+++ b/pkgs/development/libraries/libtasn1/default.nix
@@ -1,4 +1,15 @@
-{ lib, stdenv, fetchurl, fetchpatch, perl, texinfo }:
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, perl
+, texinfo
+
+# for passthru.tests
+, gnutls
+, samba
+, qemu
+}:
 
 stdenv.mkDerivation rec {
   pname = "libtasn1";
@@ -28,6 +39,10 @@ stdenv.mkDerivation rec {
   else
     null;
 
+  passthru.tests = {
+    inherit gnutls samba qemu;
+  };
+
   meta = with lib; {
     homepage = "https://www.gnu.org/software/libtasn1/";
     description = "An ASN.1 library";
