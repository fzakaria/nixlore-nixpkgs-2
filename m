From: "Pavel Shirshov" <pshirshov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brother 9020cdw support
Date: Mon, 06 Sep 2021 10:48:13 +0000
Message-ID: <136879.patch.9c570221d2cc@nixpkgs.nixlore.dev>
In-Reply-To: <136879@nixpkgs.nixlore.dev>
References: <136879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136879/commits/9c570221d2ccb11c11df96343cfa2c25f32d8148
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cups/drivers/brother-9020cdw/default.nix  | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/brother-9020cdw/default.nix

diff --git a/pkgs/misc/cups/drivers/brother-9020cdw/default.nix b/pkgs/misc/cups/drivers/brother-9020cdw/default.nix
new file mode 100644
index 000000000000..e06cc6a8b7ef
--- /dev/null
+++ b/pkgs/misc/cups/drivers/brother-9020cdw/default.nix
@@ -0,0 +1,72 @@
+{ lib, stdenv, fetchurl, cups, dpkg, gnused, makeWrapper, ghostscript, file
+, a2ps, coreutils, perl, gnugrep, which, gawk
+}:
+
+let
+version = "1.1.2-1";
+lprdeb = fetchurl {
+url = "https://download.brother.com/welcome/dlf100441/dcp9020cdwlpr-${version}.i386.deb";
+sha256 = "1z6nma489s0a0b0a8wyg38yxanz4k99dg29fyjs4jlprsvmwk56y";
+};
+
+cupsdeb = fetchurl {
+url = "https://download.brother.com/welcome/dlf100443/dcp9020cdwcupswrapper-${version}.i386.deb";
+sha256 = "04yqm1qv9p4hgp1p6mqq4siygl4056s6flv6kqln8mvmcr8zaq1s";
+};
+
+model = "dcp9020cdw";
+
+in
+stdenv.mkDerivation {
+name = "cups-brother-${model}";
+
+nativeBuildInputs = [ makeWrapper ];
+buildInputs = [ cups ghostscript dpkg a2ps gawk ];
+
+dontUnpack = true;
+
+installPhase = ''
+mkdir -p $out
+dpkg-deb -x ${cupsdeb} $out
+dpkg-deb -x ${lprdeb} $out
+
+substituteInPlace $out/opt/brother/Printers/${model}/lpd/filter${model} \
+--replace /opt "$out/opt" \
+--replace /usr/bin/perl ${perl}/bin/perl \
+--replace "BR_CFG_PATH =~" "BR_CFG_PATH = \"$out/opt/brother/Printers/${model}/\"; #" \
+--replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/${model}/\"; #" \
+--replace "PRINTER =~" "PRINTER = \"DCP9020CDW\"; #"
+
+patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+$out/opt/brother/Printers/${model}/lpd/br${model}filter
+#patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+#  $out/opt/brother/Printers/${model}/cupswrapper/brcupsconfpt1
+
+for f in \
+$out/opt/brother/Printers/${model}/cupswrapper/cupswrapper${model} \
+; do
+wrapProgram $f \
+--prefix PATH : ${lib.makeBinPath [
+coreutils ghostscript gnugrep gnused
+]}
+done
+
+mkdir -p $out/lib/cups/filter/
+ln -s $out/opt/brother/Printers/${model}/lpd/filter${model} $out/lib/cups/filter/brother_lpdwrapper_${model}
+
+mkdir -p $out/share/cups/model
+ln -s $out/opt/brother/Printers/${model}/cupswrapper/brother_${model}_printer_en.ppd $out/share/cups/model/
+
+wrapProgram $out/opt/brother/Printers/${model}/lpd/filter${model} \
+--prefix PATH ":" ${ lib.makeBinPath [ gawk ghostscript a2ps file gnused gnugrep coreutils which ] }
+'';
+
+meta = with lib; {
+homepage = "http://www.brother.com/";
+description = "Brother ${model} printer driver";
+license = licenses.unfree;
+platforms = platforms.linux;
+downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=${model}_eu&os=128";
+maintainers = [ ];
+};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ee1d7976001..1749a7c01738 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31428,6 +31428,8 @@ with pkgs;
 
   cups-bjnp = callPackage ../misc/cups/drivers/cups-bjnp { };
 
+  cups-brother-dcp9020cdw = pkgsi686Linux.callPackage ../misc/cups/drivers/brother-dcp9020cdw { };
+
   cups-brother-hl1110 = pkgsi686Linux.callPackage ../misc/cups/drivers/hl1110 { };
 
   cups-brother-hl1210w = pkgsi686Linux.callPackage ../misc/cups/drivers/hl1210w { };
