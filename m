From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] socat: add musl test
Date: Mon, 30 Jan 2023 10:55:16 +0000
Message-ID: <213552.patch.651e51ab289c@nixpkgs.nixlore.dev>
In-Reply-To: <213552@nixpkgs.nixlore.dev>
References: <213552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213552/commits/651e51ab289c1ad98732ea2c80172441dc48dabb
X-GitHub-Login: xanderio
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
