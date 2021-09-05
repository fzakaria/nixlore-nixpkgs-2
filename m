From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brother 9020CDW support
Date: Sun, 05 Sep 2021 23:48:51 +0000
Message-ID: <136782.c913249066@nixpkgs.nixlore.dev>
In-Reply-To: <136782@nixpkgs.nixlore.dev>
References: <136782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136782#issuecomment-913249066
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've managed to do it on my own, but it would be very nice to have it in the tree.

Formula:

```nix
{ lib, stdenv, fetchurl, cups, dpkg, gnused, makeWrapper, ghostscript, file
, a2ps, coreutils, perl, gnugrep, which, gawk
}:

let
version = "1.1.2-1";
lprdeb = fetchurl {
url = "https://download.brother.com/welcome/dlf100441/dcp9020cdwlpr-${version}.i386.deb";
sha256 = "1z6nma489s0a0b0a8wyg38yxanz4k99dg29fyjs4jlprsvmwk56y";
};

cupsdeb = fetchurl {
url = "https://download.brother.com/welcome/dlf100443/dcp9020cdwcupswrapper-${version}.i386.deb";
sha256 = "04yqm1qv9p4hgp1p6mqq4siygl4056s6flv6kqln8mvmcr8zaq1s";
};

in
stdenv.mkDerivation {
name = "cups-brother-dcp9020cdw";

nativeBuildInputs = [ makeWrapper ];
buildInputs = [ cups ghostscript dpkg a2ps gawk ];

dontUnpack = true;

installPhase = ''
mkdir -p $out
dpkg-deb -x ${cupsdeb} $out
dpkg-deb -x ${lprdeb} $out

substituteInPlace $out/opt/brother/Printers/dcp9020cdw/lpd/filterdcp9020cdw \
--replace /opt "$out/opt" \
--replace /usr/bin/perl ${perl}/bin/perl \
--replace "BR_CFG_PATH =~" "BR_CFG_PATH = \"$out/opt/brother/Printers/dcp9020cdw/\"; #" \
--replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/dcp9020cdw/\"; #" \
--replace "PRINTER =~" "PRINTER = \"DCP9020CDW\"; #"

patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
$out/opt/brother/Printers/dcp9020cdw/lpd/brdcp9020cdwfilter
#patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
#  $out/opt/brother/Printers/dcp9020cdw/cupswrapper/brcupsconfpt1

for f in \
$out/opt/brother/Printers/dcp9020cdw/cupswrapper/cupswrapperdcp9020cdw \
; do
wrapProgram $f \
--prefix PATH : ${lib.makeBinPath [
coreutils ghostscript gnugrep gnused
]}
done

mkdir -p $out/lib/cups/filter/
ln -s $out/opt/brother/Printers/dcp9020cdw/lpd/filterdcp9020cdw $out/lib/cups/filter/brother_lpdwrapper_dcp9020cdw

mkdir -p $out/share/cups/model
ln -s $out/opt/brother/Printers/dcp9020cdw/cupswrapper/brother_dcp9020cdw_printer_en.ppd $out/share/cups/model/

wrapProgram $out/opt/brother/Printers/dcp9020cdw/lpd/filterdcp9020cdw \
--prefix PATH ":" ${ lib.makeBinPath [ gawk ghostscript a2ps file gnused gnugrep coreutils which ] }
'';

meta = with lib; {
homepage = "http://www.brother.com/";
description = "Brother dcp9020cdw printer driver";
license = licenses.unfree;
platforms = platforms.linux;
downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=dcp9020cdw_eu&os=128";
maintainers = [ maintainers.qknight ];
};
}
```

Put it into `/etc/nixos/packages/brother` and then 

```nix
nixpkgs.config.packageOverrides = pkgs: rec {
brother9020cdw = pkgs.callPackage_i686 /etc/nixos/packages/brother { };
};
```

then  add it into `environment.systemPackages`
