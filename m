From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctzpos-cups: init at 1.2.4
Date: Tue, 09 Jun 2020 05:52:29 +0000
Message-ID: <89882.patch.684af23b5f6b@nixpkgs.nixlore.dev>
In-Reply-To: <89882@nixpkgs.nixlore.dev>
References: <89882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89882/commits/684af23b5f6b222913677ee1ec807e6351efab24
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/cups/drivers/ctzpos-cups/default.nix | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/ctzpos-cups/default.nix

diff --git a/pkgs/misc/cups/drivers/ctzpos-cups/default.nix b/pkgs/misc/cups/drivers/ctzpos-cups/default.nix
new file mode 100644
index 000000000000..0370891f3e70
--- /dev/null
+++ b/pkgs/misc/cups/drivers/ctzpos-cups/default.nix
@@ -0,0 +1,62 @@
+{ stdenv, fetchurl, cups, gcc, rpmextract }:
+
+stdenv.mkDerivation rec {
+  pname = "ctzpos-cups";
+  version = "1.2.4";
+
+  src = fetchurl {
+    url = "https://www.citizen-systems.co.jp/english/support/download/printer/driver/cups/data_cups/${version}.0/ctzpos-cups-${version}-0.src.rpm";
+    sha256 = "0lpligmhvvr0j39f5lc8f7y44zjry95d681wm65jw76alavfn1wa";
+  };
+
+  nativeBuildInputs = [ rpmextract ];
+  buildInputs = [ cups gcc ];
+
+  unpackCmd = "rpmextract $src; tar xf *.tar.bz2";
+  sourceRoot = "ctzpos-cups-${version}";
+
+  patchPhase = ''
+    for SRC in *.c; do
+      sed -i 's/inline /static inline /g' $SRC
+    done   
+  '';
+
+  buildPhase = ''
+    for SRC in *.c; do
+      OBJ=`echo $SRC | sed "s/\.c//"`
+      gcc -Wall -fPIC -O2 -o $OBJ $SRC -lcupsimage -lcups
+    done
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/cups/model
+    mkdir -p $out/lib/cups/filter
+
+    # install ppds 
+    cp -r *.ppd $out/share/cups/model/
+    chmod 0644 $out/share/cups/model/*.ppd
+
+    # install binaries
+    for SRC in *.c; do
+      OBJ=`echo $SRC | sed "s/\.c//"`
+      cp $OBJ $out/lib/cups/filter
+      chmod 0755 $OBJ
+    done
+  '';
+
+  preFixup = ''
+    for OUT in $out/lib/cups/filter/*; do
+      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+               --set-rpath ${stdenv.lib.getLib cups}/lib:${stdenv.lib.getLib gcc}/lib $OUT;
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "CUPS drivers for CITIZEN POS printers";
+    homepage = https://www.citizen-systems.co.jp/english/;
+    downloadPage = https://www.citizen-systems.co.jp/english/support/download/printer/driver/cups/index.html;
+    license = licenses.unfree;
+    maintainers = [ maintainers.noneucat ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3a6fd640311..2052c7b5fb53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26092,6 +26092,8 @@ in
 
   canon-cups-ufr2 = callPackage ../misc/cups/drivers/canon { };
 
+  ctzpos-cups = callPackage ../misc/cups/drivers/ctzpos-cups { };
+
   hll2390dw-cups = callPackage ../misc/cups/drivers/hll2390dw-cups { };
 
   mfcj470dw-cupswrapper = callPackage ../misc/cups/drivers/mfcj470dwcupswrapper { };
