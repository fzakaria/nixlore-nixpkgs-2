From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] samsung-unified-linux-driver_4_00_39: drop
Date: Tue, 10 May 2022 20:40:56 +0000
Message-ID: <172383.patch.d14b6e65fffc@nixpkgs.nixlore.dev>
In-Reply-To: <172383@nixpkgs.nixlore.dev>
References: <172383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172383/commits/d14b6e65fffc88872063d6e0c6f4635bfd6c887e
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since 2018-10-03
---
 .../cups/drivers/samsung/4.00.39/default.nix  | 44 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 45 deletions(-)
 delete mode 100644 pkgs/misc/cups/drivers/samsung/4.00.39/default.nix

diff --git a/pkgs/misc/cups/drivers/samsung/4.00.39/default.nix b/pkgs/misc/cups/drivers/samsung/4.00.39/default.nix
deleted file mode 100644
index 92f5fdc409c4..000000000000
--- a/pkgs/misc/cups/drivers/samsung/4.00.39/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-# Tested on linux-x86_64.  Might work on linux-i386.  Probably won't work on anything else.
-
-# To use this driver in NixOS, add it to printing.drivers in configuration.nix.
-# configuration.nix might look like this when you're done:
-# { pkgs, ... }: {
-#   printing = {
-#     enable = true;
-#     drivers = [ pkgs.samsungUnifiedLinuxDriver ];
-#   };
-#   (more stuff)
-# }
-# (This advice was tested on 2010 August 2.)
-
-{ lib, stdenv, fetchurl, cups, gcc, ghostscript, glibc, patchelf }:
-
-# Do not bump lightly! Visit <http://www.bchemnet.com/suldr/supported.html>
-# to see what will break when upgrading. Consider a new versioned attribute.
-let
-  cups' = lib.getLib cups;
-in stdenv.mkDerivation rec {
-  pname = "samsung-UnifiedLinuxDriver";
-  version = "4.00.39";
-
-  src = fetchurl {
-    url = "http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${version}.tar.gz";
-    sha256 = "144b4xggbzjfq7ga5nza7nra2cf6qn63z5ls7ba1jybkx1vm369k";
-  };
-
-  nativeBuildInputs = [ patchelf ];
-  buildInputs = [ cups' gcc ghostscript glibc ];
-
-  inherit gcc ghostscript glibc;
-  cups = cups';
-
-  builder = ./builder.sh;
-
-  meta = with lib; {
-    description = "Samsung's Linux printing drivers; includes binaries without source code";
-    homepage = "http://www.samsung.com/";
-    license = licenses.unfree;
-    platforms = platforms.linux;
-    broken = true;   # libscmssc.so and libmfp.so can't find their library dependencies at run-time
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d5945f9ab86..d51b392fb00b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34520,7 +34520,6 @@ with pkgs;
 
   samsung-unified-linux-driver_1_00_36 = callPackage ../misc/cups/drivers/samsung/1.00.36 { };
   samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
-  samsung-unified-linux-driver_4_00_39 = callPackage ../misc/cups/drivers/samsung/4.00.39 { };
   samsung-unified-linux-driver_4_01_17 = callPackage ../misc/cups/drivers/samsung/4.01.17.nix { };
   samsung-unified-linux-driver = res.samsung-unified-linux-driver_4_01_17;
 
