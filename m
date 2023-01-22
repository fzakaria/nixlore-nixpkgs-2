From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socat: add musl test
Date: Sun, 22 Jan 2023 21:28:13 +0000
Message-ID: <212173.patch.9ac92e4bba6e@nixpkgs.nixlore.dev>
In-Reply-To: <212173@nixpkgs.nixlore.dev>
References: <212173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212173/commits/9ac92e4bba6ec56a6b9112392c5a74fce3a25568
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of recent upgrades have broken socat on Musl, so it would be
nice to catch these in advance.
---
 pkgs/tools/networking/socat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/socat/default.nix b/pkgs/tools/networking/socat/default.nix
index edd5b0603e6b..00c0ad7bd131 100644
--- a/pkgs/tools/networking/socat/default.nix
+++ b/pkgs/tools/networking/socat/default.nix
@@ -5,6 +5,7 @@
 , readline
 , stdenv
 , which
+, buildPackages
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +31,10 @@ stdenv.mkDerivation rec {
   nativeCheckInputs = [ which nettools ];
   doCheck = false; # fails a bunch, hangs
 
+  passthru.tests = lib.optionalAttrs stdenv.buildPlatform.isLinux {
+    musl = buildPackages.pkgsMusl.socat;
+  };
+
   meta = with lib; {
     description = "Utility for bidirectional data transfer between two independent data channels";
     homepage = "http://www.dest-unreach.org/socat/";
