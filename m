From: "Sheldon Neuberger" <sneuberger@snapchat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunnel: fix compilation on darwin
Date: Sun, 28 Aug 2022 05:06:14 +0000
Message-ID: <188561.patch.446e0752e91b@nixpkgs.nixlore.dev>
In-Reply-To: <188561@nixpkgs.nixlore.dev>
References: <188561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188561/commits/446e0752e91b827967c7da5b3260ee6df85cf818
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stunnel 5.65 has a build error on darwin: `client.c:1514:11: error: use
of undeclared identifier 'environ'`. I think darwin is unique in that it
has unistd but doesn't define `environ`. I tested the resulting binary
for my stunnel use-case and it works on x86-darwin.

Introduced in:
https://github.com/NixOS/nixpkgs/commit/f6d7bf0315b59728ea4c6329287a2c2a5cd71223

Failing build: https://hydra.nixos.org/build/187400018
---
 pkgs/tools/networking/stunnel/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/stunnel/default.nix b/pkgs/tools/networking/stunnel/default.nix
index f9c33298fc31..e37aaf77f0d6 100644
--- a/pkgs/tools/networking/stunnel/default.nix
+++ b/pkgs/tools/networking/stunnel/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, openssl, nixosTests }:
+{ lib, stdenv, fetchurl, fetchpatch, openssl, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "stunnel";
@@ -10,6 +10,15 @@ stdenv.mkDerivation rec {
     # please use the contents of "https://www.stunnel.org/downloads/stunnel-${version}.tar.gz.sha256",
     # not the output of `nix-prefetch-url`
   };
+  patches = [
+    # Fixes compilation on darwin, patch is from
+    # https://github.com/mtrojnar/stunnel/pull/15.
+    (fetchpatch {
+        name = "stunnel_darwin_environ.patch";
+        url = "https://github.com/mtrojnar/stunnel/commit/d41932f6d55f639cc921007c2e180a55ef88bf00.patch";
+        sha256 = "sha256-d2K/BHE6GxvDCBIbttCHEVwH9SCu0jggNvhVHkC/qto=";
+      })
+  ];
 
   buildInputs = [ openssl ];
   configureFlags = [
