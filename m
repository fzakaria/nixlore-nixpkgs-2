From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update default.nix
Date: Fri, 24 Mar 2023 21:26:23 +0000
Message-ID: <222953.patch.3516b935f553@nixpkgs.nixlore.dev>
In-Reply-To: <222953@nixpkgs.nixlore.dev>
References: <222953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222953/commits/3516b935f553f16f725668ff2ebb88f13e212e6e
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmpreaper/default.nix | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index e9ad48411350..2999c3f40776 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -1,27 +1,12 @@
-{ stdenv, fetchurl, autoconf, automake }:
+{ sstdenv, fetchurl, bash, findutils, gawk, grep, sed, tar }:
+
 
-let
-  inherit (stdenv.lib) optional;
-  sha256-default = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
-in
 stdenv.mkDerivation rec {
   pname = "tmpreaper";
   version = "1.6.17";
-
-  buildInputs = [ autoconf automake ];
-
-  installPhase = ''
-    mkdir -p $out/sbin
-    cp tmpreaper $out/sbin
-    mkdir -p $out/share/man/man8
-    cp tmpreaper.8 $out/share/man/man8
-  '';
-
-  doCheck = false;
-
   src = fetchurl {
     url = "https://deb.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_${version}.tar.gz";
-    sha256 = sha256-default;
+    sha256 = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";;
   };
 
   meta = {
@@ -31,4 +16,5 @@ stdenv.mkDerivation rec {
     license = "GPL-2.0-only";
   };
 
+  buildInputs = [ bash findutils gawk grep sed tar ];
 }
