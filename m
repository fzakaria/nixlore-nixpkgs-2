From: "Alexander Bodoh" <zauratus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mfcj835dw-cupswrapper: init at 3.0.0-1
Date: Sat, 01 Aug 2020 17:23:47 +0000
Message-ID: <94461.patch.ed04371b2493@nixpkgs.nixlore.dev>
In-Reply-To: <94461@nixpkgs.nixlore.dev>
References: <94461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94461/commits/ed04371b2493e9ed6e71e0a9229759827c70333a
X-GitHub-Login: alexander-c-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drivers/mfcj835dwcupswrapper/default.nix  | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix

diff --git a/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix
new file mode 100644
index 000000000000..e8ba84058f06
--- /dev/null
+++ b/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix
@@ -0,0 +1,65 @@
+{ stdenv, fetchurl, mfcj835dwlpr, makeWrapper}:
+
+stdenv.mkDerivation rec {
+  pname = "mfcj835dw-cupswrapper";
+  version = "3.0.0-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf006818/mfcj835dwcupswrapper-src-${version}.tar.gz";
+    sha256 = "0gwpp46cvlq11lcszxqv6qvyjrrbp2hxdq34nb25gs8dnb21zic2";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ mfcj835dwlpr ];
+
+  buildPhase = ''
+    cd brcupsconfig
+    make all
+    cd ..
+    '';
+
+  installPhase = ''
+    TARGETFOLDER=$out/opt/brother/Printers/mfcj835dw/cupswrapper
+    mkdir -p $TARGETFOLDER
+    cp ppd/brother_mfcj835dw_printer_en.ppd $TARGETFOLDER
+    cp brcupsconfig/brcupsconfpt1 $TARGETFOLDER
+    cp cupswrapper/cupswrappermfcj835dw $TARGETFOLDER
+    sed -i -e '26,304d' $TARGETFOLDER/cupswrappermfcj835dw
+    substituteInPlace $TARGETFOLDER/cupswrappermfcj835dw \
+      --replace "\$ppd_file_name" "$TARGETFOLDER/brother_mfcj835dw_printer_en.ppd"
+
+    CPUSFILTERFOLDER=$out/lib/cups/filter
+    mkdir -p $TARGETFOLDER $CPUSFILTERFOLDER
+    ln -s ${mfcj835dwlpr}/lib/cups/filter/brother_lpdwrapper_mfcj835dw $out/lib/cups/filter/brother_lpdwrapper_mfcj835dw
+    ##TODO: Use the cups filter instead of the LPR one.
+    #cp scripts/cupswrappermfcj835dw $CPUSFILTERFOLDER/brother_lpdwrapper_mfcj835dw
+    #sed -i -e '110,258!d' $CPUSFILTERFOLDER/brother_lpdwrapper_mfcj835dw
+    #sed -i -e '33,40d' $CPUSFILTERFOLDER/brother_lpdwrapper_mfcj835dw
+    #sed -i -e '34,35d' $CPUSFILTERFOLDER/brother_lpdwrapper_mfcj835dw
+    #substituteInPlace $CPUSFILTERFOLDER/brother_lpdwrapper_mfcj835dw \
+    #  --replace "/opt/brother/$``{device_model``}/$``{printer_model``}/lpd/filter$``{printer_model``}" \
+    #    "${mfcj835dwlpr}/opt/brother/Printers/mfcj835dw/lpd/filtermfcj835dw" \
+    #  --replace "/opt/brother/Printers/$``{printer_model``}/inf/br$``{printer_model``}rc" \
+    #    "${mfcj835dwlpr}/opt/brother/Printers/mfcj835dw/inf/brmfcj835dwrc" \
+    #  --replace "/opt/brother/$``{device_model``}/$``{printer_model``}/cupswrapper/brcupsconfpt1" \
+    #    "$out/opt/brother/Printers/mfcj835dw/cupswrapper/brcupsconfpt1" \
+    #  --replace "/usr/share/cups/model/Brother/brother_" "$out/opt/brother/Printers/mfcj835dw/cupswrapper/brother_"
+    #substituteInPlace $CPUSFILTERFOLDER/brother_lpdwrapper_mfcj835dw \
+    #  --replace "$``{printer_model``}" "mfcj835dw" \
+    #  --replace "$``{printer_name``}" "MFCJ835DW"
+    '';
+
+  cleanPhase = ''
+    cd brcupsconfpt1
+    make clean
+    '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.brother.com/;
+    description = "Brother MFC-J835DW CUPS wrapper driver";
+    license = with licenses; gpl2;
+    platforms = with platforms; linux;
+    downloadPage = https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj835dw_us&os=128;
+    maintainers = with maintainers; [ zandroidius ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e514eeb37238..b65e71d8f6cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26620,6 +26620,7 @@ in
   mfcj6510dw-cupswrapper = callPackage ../misc/cups/drivers/mfcj6510dwcupswrapper { };
   mfcj6510dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj6510dwlpr { };
 
+  mfcj835dw-cupswrapper = callPackage ../misc/cups/drivers/mfcj835dwcupswrapper { };
   mfcj835dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj835dwlpr { };
 
   mfcl2700dncupswrapper = callPackage ../misc/cups/drivers/mfcl2700dncupswrapper { };
