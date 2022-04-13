From: "TQ Hirsch" <thequux@upstandinghackers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iperf3: Add support for SCTP
Date: Wed, 13 Apr 2022 20:27:37 +0000
Message-ID: <168536.patch.7ce4bc7ef288@nixpkgs.nixlore.dev>
In-Reply-To: <168536@nixpkgs.nixlore.dev>
References: <168536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168536/commits/7ce4bc7ef288dc7d85833da6d613370839c9c0d2
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Iperf3 can also benchmark SCTP when it has access to netinet/sctp.h, which is part of lksctp-tools
---
 pkgs/tools/networking/iperf/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
index 9ec491f1c570..f27a296d0462 100644
--- a/pkgs/tools/networking/iperf/3.nix
+++ b/pkgs/tools/networking/iperf/3.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, openssl, fetchpatch }:
+{ lib, stdenv, fetchurl, openssl, fetchpatch, lksctp-tools }:
 
 stdenv.mkDerivation rec {
   pname = "iperf";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0pvy1cj92phpbldw0bdc0ds70n8irqcyn1ybyis0a6nnz84v936y";
   };
 
-  buildInputs = [ openssl ];
+  buildInputs = [ openssl lksctp-tools ];
   configureFlags = [
     "--with-openssl=${openssl.dev}"
   ];
