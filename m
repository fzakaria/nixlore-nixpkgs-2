From: "Alex" <41120880+pseud0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update default.nix
Date: Thu, 02 Feb 2023 11:58:55 +0000
Message-ID: <214165.patch.a5025c00c196@nixpkgs.nixlore.dev>
In-Reply-To: <214165@nixpkgs.nixlore.dev>
References: <214165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214165/commits/a5025c00c196a583ef9b1b3acf64ab4a9d9a6dcc
X-GitHub-Login: pseud0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bootloadhid/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/bootloadhid/default.nix b/pkgs/tools/misc/bootloadhid/default.nix
index 09013946d80c..8f17291ed6b9 100644
--- a/pkgs/tools/misc/bootloadhid/default.nix
+++ b/pkgs/tools/misc/bootloadhid/default.nix
@@ -1,4 +1,3 @@
-#{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }}:
 { pkgs, lib, stdenv, fetchFromGitHub }:
 stdenv.mkDerivation rec {
   pname = "bootloadhid";
@@ -10,8 +9,7 @@ stdenv.mkDerivation rec {
     rev = "32af8b1abe23f3995e94e8eed0c771e59b959d30";
     sha256 = "17nml7siwk4v134r3cc5sqlg1m4780qy6sr8vz6bh5qgwp6hmj77";
   };
-
-  #nativeBuildInputs = [ ];
+  
   buildInputs = with pkgs; [ pkgsCross.avr.buildPackages.gcc libusb-compat-0_1 ];
 
   buildPhase = ''
