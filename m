From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtest86+: 5.01 -> 6.00-beta2, build EFI executable
Date: Thu, 07 Apr 2022 10:40:08 +0000
Message-ID: <167680.patch.2fcce65e33ca@nixpkgs.nixlore.dev>
In-Reply-To: <167680@nixpkgs.nixlore.dev>
References: <167680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167680/commits/2fcce65e33ca87ea8ca0d3c5d13d14eaac7e4f3a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/memtest86+/default.nix | 35 ++++++++++++++------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/memtest86+/default.nix b/pkgs/tools/misc/memtest86+/default.nix
index 0db6f9f72872..439993d34e51 100644
--- a/pkgs/tools/misc/memtest86+/default.nix
+++ b/pkgs/tools/misc/memtest86+/default.nix
@@ -1,25 +1,28 @@
-{ lib, stdenv, fetchgit }:
+{ lib, stdenv, fetchFromGitHub }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "memtest86+";
-  version = "5.01-coreboot-002";
-
-  src = fetchgit {
-    url = "https://review.coreboot.org/memtest86plus.git";
-    rev = "v002";
-    sha256 = "0cwx20yja24bfknqh1rjb5rl2c0kwnppzsisg1dibbak0l8mxchk";
+  # FIXME: wait for stable release
+  version = "6.00-beta2";
+
+  src = fetchFromGitHub {
+    owner = "memtest86plus";
+    repo = "memtest86plus";
+    rev = "v${version}";
+    sha256 = "sha256-U3++iJa0Zj3g2SZTJ0jom7raAu+LGqiOKZEputs/YfM=";
   };
 
-  NIX_CFLAGS_COMPILE = "-I. -std=gnu90";
-
-  hardeningDisable = [ "all" ];
-
-  buildFlags = [ "memtest.bin" ];
-
-  doCheck = false; # fails
+  buildPhase = let
+    bits = if stdenv.is32bit then "32"
+           else if stdenv.is64bit then "64"
+           else throw "unsupported system!";
+  in ''
+    cd build${bits}
+    make memtest.bin memtest.efi
+  '';
 
   installPhase = ''
-    install -Dm0444 -t $out/ memtest.bin
+    install -Dm0444 -t $out/ memtest.bin memtest.efi
   '';
 
   meta = {
