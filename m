From: "Jakob Leifhelm" <jakob.leifhelm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mfcj5620dw: init at 3.0.1-1
Date: Fri, 07 Apr 2023 08:56:09 +0000
Message-ID: <225131.patch.2136d190d3f9@nixpkgs.nixlore.dev>
In-Reply-To: <225131@nixpkgs.nixlore.dev>
References: <225131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225131/commits/2136d190d3f97a6e2af5ca37b22392d897262d10
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../brother/mfcj5620dw/cupswrapper.nix        | 64 +++++++++++++
 .../cups/drivers/brother/mfcj5620dw/lpr.nix   | 93 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 3 files changed, 160 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/brother/mfcj5620dw/cupswrapper.nix
 create mode 100644 pkgs/misc/cups/drivers/brother/mfcj5620dw/lpr.nix

diff --git a/pkgs/misc/cups/drivers/brother/mfcj5620dw/cupswrapper.nix b/pkgs/misc/cups/drivers/brother/mfcj5620dw/cupswrapper.nix
new file mode 100644
index 000000000000..2d378acfb731
--- /dev/null
+++ b/pkgs/misc/cups/drivers/brother/mfcj5620dw/cupswrapper.nix
@@ -0,0 +1,64 @@
+{ lib, stdenv, fetchurl, mfcj5620dwlpr, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "mfcj5620dw-cupswrapper";
+  version = "3.0.1-1";
+
+  src = fetchurl {
+    url =
+      "https://download.brother.com/welcome/dlf101201/brother_mfcj5620dw_GPL_source_${version}.tar.gz";
+    sha256 = "sha256-CnmBpzW/eeeXWCq8CMaErQb8m4RDjLuV6vjzjumr8/8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ mfcj5620dwlpr ];
+
+  patchPhase = ''
+    WRAPPER=cupswrapper/cupswrappermfcj5620dw
+
+    substituteInPlace $WRAPPER \
+    --replace /opt "${mfcj5620dwlpr}/opt" \
+    --replace /usr "${mfcj5620dwlpr}/usr" \
+    --replace /etc "$out/etc"
+
+    substituteInPlace $WRAPPER \
+    --replace "cp " "cp -p "
+  '';
+
+  buildPhase = ''
+    cd brcupsconfig
+    make all
+    cd ..
+  '';
+
+  installPhase = ''
+    TARGETFOLDER=$out/opt/brother/Printers/mfcj5620dw/cupswrapper/
+    PPDFOLDER=$out/share/cups/model/
+    FILTERFOLDER=$out/lib/cups/filter/
+
+    mkdir -p $TARGETFOLDER
+    mkdir -p $PPDFOLDER
+    mkdir -p $FILTERFOLDER
+
+    cp brcupsconfig/brcupsconfig $TARGETFOLDER
+    cp cupswrapper/cupswrappermfcj5620dw $TARGETFOLDER
+    cp ppd/brother_mfcj5620dw_printer_en.ppd $PPDFOLDER
+
+    ln -s ${mfcj5620dwlpr}/lib/cups/filter/brother_lpdwrapper_mfcj5620dw $FILTERFOLDER/
+  '';
+
+  cleanPhase = ''
+    cd brcupsconfig
+    make clean
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother MFC-J5620DW CUPS wrapper driver";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    downloadPage =
+      "http://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj5620dw_us_eu_as&os=128";
+    maintainers = [ lib.maintainers.leifhelm ];
+  };
+}
diff --git a/pkgs/misc/cups/drivers/brother/mfcj5620dw/lpr.nix b/pkgs/misc/cups/drivers/brother/mfcj5620dw/lpr.nix
new file mode 100644
index 000000000000..71ec96731bee
--- /dev/null
+++ b/pkgs/misc/cups/drivers/brother/mfcj5620dw/lpr.nix
@@ -0,0 +1,93 @@
+{ lib, stdenv, fetchurl, cups, dpkg, ghostscript, a2ps, coreutils, gnused, gawk
+, file, util-linux, xxd, runtimeShell, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "mfcj5620dw-lpr";
+  version = "3.0.1-1";
+
+  src = fetchurl {
+    url =
+      "https://download.brother.com/welcome/dlf101194/mfcj5620dwlpr-${version}.i386.deb";
+    sha256 = "sha256-45q7Y5GX6kXtlBjOuUx/k3Jo+J3FIdRFxTUCouleDz0=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ cups ghostscript dpkg a2ps ];
+
+  dontUnpack = true;
+
+  brprintconf_mfcj5620dw_script = ''
+    #!${runtimeShell}
+    cd $(mktemp -d)
+    ln -s @out@/usr/bin/brprintconf_mfcj5620dw_patched brprintconf_mfcj5620dw_patched
+    ln -s @out@/opt/brother/Printers/mfcj5620dw/inf/brmfcj5620dwfunc brmfcj5620dwfunc
+    ln -s @out@/opt/brother/Printers/mfcj5620dw/inf/brmfcj5620dwrc brmfcj5620dwrc
+    ./brprintconf_mfcj5620dw_patched "$@"
+  '';
+
+  brmfcj5620dwfilter_script = ''
+    #!${runtimeShell}
+    cd $(mktemp -d)
+    ln -s @out@/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter_patched brmfc5620dwfilter_patched
+    ln -s @out@/opt/brother/Printers/mfcj5620dw/inf/ImagingArea ImagingArea
+    ln -s @out@/opt/brother/Printers/mfcj5620dw/inf/PaperDimension PaperDimension
+    ./brmfc5620dwfilter_patched "$@"
+  '';
+
+  installPhase = ''
+    dpkg-deb -x $src $out
+    substituteInPlace $out/opt/brother/Printers/mfcj5620dw/lpd/filtermfcj5620dw \
+      --replace /opt "$out/opt"
+    substituteInPlace $out/opt/brother/Printers/mfcj5620dw/lpd/psconvertij2 \
+      --replace "GHOST_SCRIPT=`which gs`" "GHOST_SCRIPT=${ghostscript}/bin/gs"
+    substituteInPlace $out/opt/brother/Printers/mfcj5620dw/inf/setupPrintcapij \
+      --replace "/opt/brother/Printers" "$out/opt/brother/Printers" \
+      --replace "printcap.local" "printcap"
+
+    patchelf --set-interpreter ${stdenv.cc.libc.out}/lib/ld-linux.so.2 \
+      --set-rpath $out/opt/brother/Printers/mfcj5620dw/inf:$out/opt/brother/Printers/mfcj5620dw/lpd \
+      $out/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter
+    patchelf --set-interpreter ${stdenv.cc.libc.out}/lib/ld-linux.so.2 $out/usr/bin/brprintconf_mfcj5620dw
+
+    #stripping the hardcoded path.
+    ${util-linux}/bin/hexdump -ve '1/1 "%.2X"' $out/usr/bin/brprintconf_mfcj5620dw | \
+    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F6272257366756E6300.62726d66636a36353130647766756e6300000000000000000000000000000000000000000000.' | \
+    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F62722573726300.62726D66636A363531306477726300000000000000000000000000000000000000000000.' | \
+    ${xxd}/bin/xxd -r -p > $out/usr/bin/brprintconf_mfcj5620dw_patched
+    chmod +x $out/usr/bin/brprintconf_mfcj5620dw_patched
+    #executing from current dir. segfaults if it's not r\w.
+    mkdir -p $out/bin
+    echo -n "$brprintconf_mfcj5620dw_script" > $out/bin/brprintconf_mfcj5620dw
+    chmod +x $out/bin/brprintconf_mfcj5620dw
+    substituteInPlace $out/bin/brprintconf_mfcj5620dw --replace @out@ $out
+
+    ${util-linux}/bin/hexdump -ve '1/1 "%.2X"' $out/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter | \
+    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F496D6167696E674172656100.496D6167696E6741726561000000000000000000000000000000000000000000000000000000000000.' | \
+    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F506170657244696D656E73696F6E00.506170657244696D656E73696F6E000000000000000000000000000000000000000000000000000000000000.' | \
+    ${xxd}/bin/xxd -r -p > $out/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter_patched
+    chmod +x $out/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter_patched
+    #executing from current dir. segfaults if it's not r\w.
+    echo -n "$brmfcj5620dwfilter_script" > $out/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter
+    chmod +x $out/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter
+    substituteInPlace $out/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter --replace @out@ $out
+
+    mkdir -p $out/lib/cups/filter/
+    ln -s $out/opt/brother/Printers/mfcj5620dw/lpd/filtermfcj5620dw $out/lib/cups/filter/brother_lpdwrapper_mfcj5620dw
+
+    wrapProgram $out/opt/brother/Printers/mfcj5620dw/lpd/psconvertij2 \
+      --prefix PATH ":" ${lib.makeBinPath [ coreutils gnused gawk ]}
+    wrapProgram $out/opt/brother/Printers/mfcj5620dw/lpd/filtermfcj5620dw \
+      --prefix PATH ":" ${lib.makeBinPath [ coreutils gnused file ghostscript a2ps ]}
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother MFC-J5620DW LPR driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    downloadPage =
+      "https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj5620dw_us_eu&os=128";
+    maintainers = [ lib.maintainers.leifhelm ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4057e0ca1dd7..c3302e5cd140 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38939,6 +38939,9 @@ with pkgs;
   mfcj470dw-cupswrapper = callPackage ../misc/cups/drivers/mfcj470dwcupswrapper { };
   mfcj470dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj470dwlpr { };
 
+  mfcj5620dw-cupswrapper = callPackage ../misc/cups/drivers/brother/mfcj5620dw/cupswrapper.nix { };
+  mfcj5620dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/brother/mfcj5620dw/lpr.nix { };
+
   mfcj6510dw-cupswrapper = callPackage ../misc/cups/drivers/mfcj6510dwcupswrapper { };
   mfcj6510dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj6510dwlpr { };
 
