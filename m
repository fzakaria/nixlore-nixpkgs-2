From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgcrypt: add patch for CVE-2021-33560
Date: Sat, 26 Jun 2021 17:49:09 +0000
Message-ID: <128238.patch.7f356d8bceab@nixpkgs.nixlore.dev>
In-Reply-To: <128238@nixpkgs.nixlore.dev>
References: <128238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128238/commits/7f356d8bceabda9ab90e9d197e4581b3f09906a8
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same cherry-pick as used by debian
---
 pkgs/development/libraries/libgcrypt/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
index 6b761d2170c3..3a9632e1a6b7 100644
--- a/pkgs/development/libraries/libgcrypt/default.nix
+++ b/pkgs/development/libraries/libgcrypt/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, gettext, libgpgerror, enableCapabilities ? false, libcap, buildPackages }:
+{ lib, stdenv, fetchurl, fetchpatch, gettext, libgpgerror, enableCapabilities ? false, libcap, buildPackages }:
 
 assert enableCapabilities -> stdenv.isLinux;
 
@@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ssENCRUTsnHkcXcnRgex/7o9lbGIu/qHl/lIrskFPFo=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2021-33560.patch";
+      url = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgcrypt.git;a=blobdiff_plain;f=cipher/elgamal.c;h=eead45022abc9d367563f065071afbbf9b5e3e55;hp=9835122fb18c615f58ad1ea580682dfb48970bf1;hb=3462280f2e23e16adf3ed5176e0f2413d8861320;hpb=8d3db6add149696bd777c6969442d771e9efdecf";
+      sha256 = "01kxy41bddhphizjyha5nwh9k6np7s4b1cfljxgwywc5hvdsz0zx";
+    })
+  ];
+
   outputs = [ "out" "dev" "info" ];
   outputBin = "dev";
 
