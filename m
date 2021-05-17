From: "Silvano Sallese" <silvano.sallese@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mfcj430w{lpr,-cupswrapper}: init at 3.0.0-1
Date: Mon, 17 May 2021 00:21:24 +0000
Message-ID: <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
In-Reply-To: <123305@nixpkgs.nixlore.dev>
References: <123305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123305/commits/a60a3555ce4267ec2e8a068fb1e4f6c6d0c4cd51
X-GitHub-Login: svavs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 --
 .../drivers/mfcj430wcupswrapper/default.nix   | 62 +++++++++++++++++++
 .../misc/cups/drivers/mfcj430wlpr/default.nix | 45 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 4 files changed, 111 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix
 create mode 100644 pkgs/misc/cups/drivers/mfcj430wlpr/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 96921e58ca9f..3d510de3b304 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17226,12 +17226,6 @@
     githubId = 144952;
     name = "Suvash Thapaliya";
   };
-  svavs = {
-    name = "Silvano Sallese";
-    email = "silvano.sallese+nixpkgs@gmail.com";
-    github = "svavs";
-    githubId = 1369198;
-  };
   sveitser = {
     email = "sveitser@gmail.com";
     github = "sveitser";
diff --git a/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix
new file mode 100644
index 000000000000..3f1d0e6d3973
--- /dev/null
+++ b/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix
@@ -0,0 +1,62 @@
+{ lib, stdenv, fetchurl, makeWrapper, cups, perl, coreutils, gnused, gnugrep, pkgs, mfcj430wlpr }:
+
+stdenv.mkDerivation rec {
+  pname = "mfcj430w-cupswrapper";
+  version = "3.0.0-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf006803/mfcj430wcupswrapper-src-${version}.tar.gz";
+    sha256 = "1gryrjx5cbfzrzf6qvbbqnprs3zrkmzvrrbggjy09f8apa2c5dlb";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ cups perl coreutils gnused gnugrep mfcj430wlpr ];
+
+  patchPhase = ''
+    WRAPPER=cupswrapper/cupswrappermfcj430w
+
+    substituteInPlace $WRAPPER \
+    --replace /opt "${mfcj430wlpr}/opt" \
+    --replace /usr "${mfcj430wlpr}/usr" \
+    --replace /etc "$out/etc"
+
+    substituteInPlace $WRAPPER \
+    --replace "\`cp " "\`cp -p " \
+    --replace "\`mv " "\`cp -p "
+  '';
+
+  buildPhase = ''
+    cd brcupsconfig
+    make all
+    cd ..
+  '';
+
+  installPhase = ''
+    TARGETFOLDER=$out/opt/brother/Printers/mfcj430w/cupswrapper/
+    CUPSPPD_DIR=$out/share/cups/model
+    CUPSFILTER_DIR=$out/lib/cups/filter
+
+    mkdir -p $TARGETFOLDER
+
+    cp brcupsconfig/brcupsconfpt1 $TARGETFOLDER
+    cp cupswrapper/cupswrappermfcj430w $TARGETFOLDER/
+    cp ppd/brother_mfcj430w_printer_en.ppd $TARGETFOLDER/
+
+    mkdir -p $CUPSPPD_DIR
+    ln -s $TARGETFOLDER/brother_mfcj430w_printer_en.ppd $CUPSPPD_DIR
+  '';
+
+  cleanPhase = ''
+    cd brcupsconfig
+    make clean
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.brother.com/";
+    description = "Brother MFC-J430W CUPS wrapper driver";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj430w_all&os=128&autolayerclose=1";
+    maintainers = with maintainers; [ svavs ];
+  };
+}
diff --git a/pkgs/misc/cups/drivers/mfcj430wlpr/default.nix b/pkgs/misc/cups/drivers/mfcj430wlpr/default.nix
new file mode 100644
index 000000000000..3669a9641c70
--- /dev/null
+++ b/pkgs/misc/cups/drivers/mfcj430wlpr/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchurl, cups, dpkg, ghostscript, a2ps, coreutils, gnused, gawk, file, makeWrapper, glibc }:
+
+stdenv.mkDerivation rec {
+  pname = "mfcj430w-cupswrapper";
+  version = "3.0.0-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf006570/mfcj430wlpr-${version}.i386.deb";
+    sha256 = "0an3xq9gmml2dxwba6jk6m2aypaa8jii7lzqgk7y46acf5ar09da";
+  };
+
+  nativeBuildInputs = [ makeWrapper dpkg ];
+  buildInputs = [ cups ghostscript a2ps ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    dpkg-deb -x $src $out
+
+    substituteInPlace $out/opt/brother/Printers/mfcj430w/lpd/filtermfcj430w \
+      --replace /opt "$out/opt" \
+
+    sed -i '/GHOST_SCRIPT=/c\GHOST_SCRIPT=gs' $out/opt/brother/Printers/mfcj430w/lpd/psconvertij2
+
+    patchelf --set-interpreter ${lib.getLib glibc}/lib/ld-linux.so.2 $out/opt/brother/Printers/mfcj430w/lpd/brmfcj430wfilter
+
+    mkdir -p $out/lib/cups/filter/
+    ln -s $out/opt/brother/Printers/mfcj430w/lpd/filtermfcj430w $out/lib/cups/filter/brother_lpdwrapper_mfcj430w
+
+    wrapProgram $out/opt/brother/Printers/mfcj430w/lpd/psconvertij2 \
+      --prefix PATH ":" ${lib.makeBinPath [ gnused coreutils gawk ] }
+
+    wrapProgram $out/opt/brother/Printers/mfcj430w/lpd/filtermfcj430w \
+      --prefix PATH ":" ${lib.makeBinPath [ ghostscript a2ps file gnused coreutils ] }
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.brother.com/";
+    description = "Brother MFC-J430W LPR driver";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj430w_all&os=128&autolayerclose=1";
+    maintainers = with maintainers; [ svavs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50e0e08aab7a..e0af5e455d39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41069,6 +41069,10 @@ with pkgs;
   mfcj470dw-cupswrapper = callPackage ../misc/cups/drivers/mfcj470dwcupswrapper { };
   mfcj470dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj470dwlpr { };
 
+  # Brother MFC-J430W
+  mfcj430w-cupswrapper = callPackage ../misc/cups/drivers/mfcj430wcupswrapper { };
+  mfcj430wlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj430wlpr { };
+
   mfcj6510dw-cupswrapper = callPackage ../misc/cups/drivers/mfcj6510dwcupswrapper { };
   mfcj6510dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj6510dwlpr { };
 
