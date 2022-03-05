From: "Jens Schneider" <jens.schneider.ac@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Sat, 05 Mar 2022 10:22:04 +0000
Message-ID: <162871.patch.d99766b64805@nixpkgs.nixlore.dev>
In-Reply-To: <162871@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871/commits/d99766b64805d575e2df59356d594d40bf717f16
X-GitHub-Login: JensAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add printer driver and cupswrapper for brother dcpj315w.
The package was inspired by the implementation of
dcp9020cdw{lpr,-cupswrapper}.
---
 .../cups/drivers/brother/dcpj315w/default.nix | 102 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/brother/dcpj315w/default.nix

diff --git a/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix b/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
new file mode 100644
index 000000000000..08f81a1dfc2d
--- /dev/null
+++ b/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
@@ -0,0 +1,102 @@
+{ lib
+, stdenv
+, fetchurl
+, cups
+, dpkg
+, gnused
+, makeWrapper
+, ghostscript
+, file
+, a2ps
+, coreutils
+, gnugrep
+, which
+, gawk
+}:
+
+let
+  version = "1.1.3";
+  model = "dcpj315w";
+in
+rec {
+  driver = stdenv.mkDerivation {
+    pname = "${model}-lpr";
+    inherit version;
+
+    src = fetchurl {
+      url= "https://download.brother.com/welcome/dlf005591/dcpj315wlpr-${version}-1.i386.deb";
+      sha256 = "1myc6jrbkk6rbx1ynhac24l3hlkz7dmic557rz6q69fc54m69zmi";
+    };
+
+    nativeBuildInputs = [ dpkg makeWrapper ];
+    buildInputs = [ cups ghostscript a2ps gawk ];
+    unpackPhase = "dpkg-deb -x $src $out";
+
+    installPhase = ''
+      substituteInPlace $out/opt/brother/Printers/${model}/lpd/filter${model} \
+      --replace /opt "$out/opt"
+ 
+      substituteInPlace $out/opt/brother/Printers/${model}/inf/brdcpj315wrc \
+      --replace "Letter" "A4"
+
+      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      $out/opt/brother/Printers/${model}/lpd/br${model}filter
+
+      mkdir -p $out/lib/cups/filter/
+      ln -s $out/opt/brother/Printers/${model}/lpd/filter${model} $out/lib/cups/filter/brlpdwrapper${model}
+
+      wrapProgram $out/opt/brother/Printers/${model}/lpd/filter${model} \
+        --prefix PATH ":" ${lib.makeBinPath [
+          gawk
+          ghostscript
+          a2ps
+          file
+          gnused
+          gnugrep
+          coreutils
+          which
+        ]}
+    '';
+
+    meta = with lib; {
+      homepage = "http://www.brother.com/";
+      description = "Brother ${model} printer driver";
+      license = licenses.unfree;
+      platforms = platforms.linux;
+      downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=as_ot&lang=en&prod=${model}_eu&os=128";
+      maintainers = with maintainers; [ jensac ];
+    };
+  };
+
+  cupswrapper = stdenv.mkDerivation {
+    pname = "${model}-cupswrapper";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://download.brother.com/welcome/dlf005593/dcpj315wcupswrapper-${version}-1.i386.deb";
+      sha256 = "0xvcav8wzairdd35cw9wn0mcji9lzq8aqp6pfddizjcnnfnzwxxk";
+    };
+
+    nativeBuildInputs = [ dpkg makeWrapper ];
+    buildInputs = [ cups ghostscript a2ps gawk ];
+    unpackPhase = "dpkg-deb -x $src $out";
+
+    installPhase = ''
+      for f in $out/opt/brother/Printers/${model}/cupswrapper/cupswrapper${model}; do
+        wrapProgram $f --prefix PATH : ${lib.makeBinPath [ coreutils ghostscript gnugrep gnused ]}
+      done
+
+      mkdir -p $out/share/cups/model
+      ln -s $out/opt/brother/Printers/${model}/cupswrapper/brother_${model}_printer_en.ppd $out/share/cups/model/
+    '';
+
+    meta = with lib; {
+      homepage = "http://www.brother.com/";
+      description = "Brother ${model} printer CUPS wrapper driver";
+      license = licenses.unfree;
+      platforms = platforms.linux;
+      downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=as_ot&lang=en&prod=${model}_eu&os=128";
+      maintainers = with maintainers; [ jensac ];
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b53cd082929..2698a9447d87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33028,6 +33028,10 @@ with pkgs;
 
   cups-bjnp = callPackage ../misc/cups/drivers/cups-bjnp { };
 
+  dcpj315wlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcpj315w { }).driver;
+
+  dcpj315w-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcpj315w { }).cupswrapper;
+
   dcp9020cdwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).driver;
 
   dcp9020cdw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).cupswrapper;
