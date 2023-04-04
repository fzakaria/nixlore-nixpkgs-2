From: "Wanja Hentze" <wanja.hentze@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyrsa: use OpenSSL 1.1.x instead of 3.x
Date: Tue, 04 Apr 2023 15:03:47 +0000
Message-ID: <224668.patch.b5fb3a2c8115@nixpkgs.nixlore.dev>
In-Reply-To: <224668@nixpkgs.nixlore.dev>
References: <224668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224668/commits/b5fb3a2c811550483875a4ddf193bd8c4487910d
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of easyrsa (3.0.8) is not actually compatible with OpenSSL 3.x, support was only added in easyrsa 3.0.9:
https://github.com/OpenVPN/easy-rsa/releases/tag/v3.0.9
Using OpenSSL 1.1.x instead fixes several problems with easyrsa, including
https://github.com/OpenVPN/easy-rsa/issues/454
---
 pkgs/tools/networking/easyrsa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/easyrsa/default.nix b/pkgs/tools/networking/easyrsa/default.nix
index 34e326858fdc..c183bed7fd60 100644
--- a/pkgs/tools/networking/easyrsa/default.nix
+++ b/pkgs/tools/networking/easyrsa/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, openssl, runtimeShell }:
+{ lib, stdenv, fetchFromGitHub, openssl_1_1, runtimeShell }:
 
 let
   version = "3.0.8";
@@ -22,7 +22,7 @@ in stdenv.mkDerivation {
     install -D -m755 easyrsa3/easyrsa $out/bin/easyrsa
     substituteInPlace $out/bin/easyrsa \
       --subst-var out \
-      --subst-var-by openssl ${openssl.bin}/bin/openssl
+      --subst-var-by openssl ${openssl_1_1.bin}/bin/openssl
 
     # Helper utility
     cat > $out/bin/easyrsa-init <<EOF
