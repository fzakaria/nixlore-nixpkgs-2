From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webalizer: 2.23-05 -> 2.23.08
Date: Mon, 22 May 2023 16:54:35 +0000
Message-ID: <233456.patch.3456657a947a@nixpkgs.nixlore.dev>
In-Reply-To: <233456@nixpkgs.nixlore.dev>
References: <233456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233456/commits/3456657a947a132ab71143c59d89c99aeec85aa4
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update version and replace mirror, because previously used mirror is unavailable
---
 pkgs/tools/networking/webalizer/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/webalizer/default.nix b/pkgs/tools/networking/webalizer/default.nix
index 4c2354b5f7fb..c8945fa454aa 100644
--- a/pkgs/tools/networking/webalizer/default.nix
+++ b/pkgs/tools/networking/webalizer/default.nix
@@ -2,24 +2,26 @@
 
 stdenv.mkDerivation rec {
   pname = "webalizer";
-  version = "2.23-05";
+  version = "2.23.08";
 
   src = fetchurl {
-    url = "ftp://ftp.mrunix.net/pub/webalizer/webalizer-${version}-src.tar.bz2";
-    sha256 = "0nl88y57a7gawfragj3viiigfkh5sgivfb4n0k89wzcjw278pj5g";
+    url = "https://ftp.debian.org/debian/pool/main/w/webalizer/webalizer_${version}.orig.tar.gz";
+    sha256 = "sha256-7a3bWqQcxKCBoVAOP6lmFdS0G8Eghrzt+ZOAGM557Y0=";
   };
 
   # Workaround build failure on -fno-common toolchains:
   #   ld: dns_resolv.o:(.bss+0x20): multiple definition of `system_info'; webalizer.o:(.bss+0x76e0): first defined here
   env.NIX_CFLAGS_COMPILE = "-fcommon";
 
+  installFlags = [ "MANDIR=\${out}/share/man/man1" ];
+
   preConfigure =
     ''
       substituteInPlace ./configure \
         --replace "--static" ""
     '';
 
-  buildInputs = [zlib libpng gd geoip db];
+  buildInputs = [ zlib libpng gd geoip db ];
 
   configureFlags = [
     "--enable-dns"
