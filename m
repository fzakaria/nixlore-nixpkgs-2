From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] epson-201202w: init at 1.0.0
Date: Sat, 12 Feb 2022 01:10:58 +0000
Message-ID: <159393.patch.ca51f6fa6710@nixpkgs.nixlore.dev>
In-Reply-To: <159393@nixpkgs.nixlore.dev>
References: <159393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159393/commits/ca51f6fa67108efaa6f4b1d2f85f494e10b1d889
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost verbatim copy of epson-201106w
---
 pkgs/misc/drivers/epson-201202w/default.nix | 77 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/misc/drivers/epson-201202w/default.nix

diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
new file mode 100644
index 000000000000..a37b3064278f
--- /dev/null
+++ b/pkgs/misc/drivers/epson-201202w/default.nix
@@ -0,0 +1,77 @@
+{ lib, stdenv, fetchurl, rpmextract, autoreconfHook, file, libjpeg, cups }:
+
+stdenv.mkDerivation rec {
+  pname = "epson-201202w";
+  version = "1.0.0";
+
+  src = fetchurl {
+    # NOTE: Don't forget to update the webarchive link too!
+    urls = [
+      "http://download.ebz.epson.net/dsc/f/01/00/01/77/09/d9c270238d35e885c89b4686665b383be8308fb8/epson-inkjet-printer-201202w-${version}-1lsb3.2.src.rpm"
+      "http://web.archive.org/web/20220212002603/http://download.ebz.epson.net/dsc/f/01/00/01/77/09/d9c270238d35e885c89b4686665b383be8308fb8/epson-inkjet-printer-201202w-1.0.0-1lsb3.2.src.rpm"
+    ];
+
+    hash = "sha256-Rq3vDVJolFB+Yi2OiJbT7Lrf+yhJMdfbxGwGYqUNzY0=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook file rpmextract ];
+
+  buildInputs = [ cups libjpeg ];
+
+  unpackPhase = ''
+    rpmextract $src
+    tar -zxf epson-inkjet-printer-201202w-${version}.tar.gz
+    tar -zxf epson-inkjet-printer-filter-${version}.tar.gz
+    for ppd in epson-inkjet-printer-201202w-${version}/ppds/*; do
+      substituteInPlace $ppd --replace "/opt/epson-inkjet-printer-201202w" "$out"
+      substituteInPlace $ppd --replace "/cups/lib" "/lib/cups"
+    done
+    cd epson-inkjet-printer-filter-${version}
+  '';
+
+  preConfigure = ''
+    chmod +x configure
+  '';
+
+  ldflags = [
+    "-Wl"
+    "--no-as-needed"
+  ];
+
+  postInstall = ''
+    cd ../epson-inkjet-printer-201202w-${version}
+    cp -a lib64 resource watermark $out
+    mkdir -p $out/share/cups/model/epson-inkjet-printer-201202w
+    cp -a ppds $out/share/cups/model/epson-inkjet-printer-201202w/
+    cp -a Manual.txt $out/doc/
+    cp -a README $out/doc/README.driver
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.openprinting.org/driver/epson-201202w";
+    description = "Epson printer driver (XP-102 103 Series, XP-202 203 206 Series, XP-205 207 Series, XP-30 33 Series)";
+    longDescription = ''
+      This software is a filter program used with the Common UNIX Printing
+      System (CUPS) under Linux. It supplies high quality printing with
+      Seiko Epson Color Ink Jet Printers.
+      List of printers supported by this package:
+        Epson XP-102 Series
+        Epson XP-103 Series
+        Epson XP-202 Series
+        Epson XP-203 Series
+        Epson XP-206 Series
+        Epson XP-205 Series
+        Epson XP-207 Series
+        Epson XP-30 Series
+        Epson XP-33 Series
+      To use the driver adjust your configuration.nix file:
+        services.printing = {
+          enable = true;
+          drivers = [ pkgs.epson-201202w ];
+        };
+    '';
+    license = with licenses; [ epson lgpl21 ];
+    platforms = with platforms; linux ++ darwin;
+    maintainers = with maintainers; [ nphilou ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf00bf10fc8b..aca14987ac57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37127,6 +37127,8 @@ with pkgs;
 
   epson_201207w = callPackage ../misc/drivers/epson_201207w { };
 
+  epson-201202w = callPackage ../misc/drivers/epson-201202w { };
+
   epson-201401w = callPackage ../misc/drivers/epson-201401w { };
 
   epson-201106w = callPackage ../misc/drivers/epson-201106w { };
