From: "RobbieJennings" <RobbieJennings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Vuescan
Date: Wed, 25 Jun 2025 17:48:36 +0000
Message-ID: <217996.c3005651461@nixpkgs.nixlore.dev>
In-Reply-To: <217996@nixpkgs.nixlore.dev>
References: <217996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217996#issuecomment-3005651461
X-GitHub-Login: RobbieJennings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamzwakk I had the same issues trying to get my v550 to work with Vuescan. I ended up having to package the plugin myself separately to the epkowa plugin and use an activation script to make symlinks into the correct locations in /usr. I believe this is because Vuescan expects to be able to access these files using their absolute path.

[This forum post may be helpful to identify which files would be needed for your scanner](https://discuss.pixls.us/t/is-anyone-successfully-using-an-epson-v700-on-linux/15573/3)

My Vuescan package looks like this:
```
{ lib, stdenv, fetchurl, autoPatchelfHook, gnutar, wrapGAppsHook, glibc, gtk3
, makeDesktopItem }:

let
  pname = "vuescan";
  version = "9.8";
  desktopItem = makeDesktopItem {
    name = "VueScan";
    desktopName = "VueScan";
    genericName = "Scanning Program";
    comment = "Scanning Program";
    icon = "vuescan";
    terminal = false;
    type = "Application";
    startupNotify = true;
    categories = [ "Graphics" "Utility" ];
    keywords = [ "scan" "scanner" ];
    exec = "vuescan";
  };
in stdenv.mkDerivation rec {
  name = "${pname}-${version}";

  src = fetchurl {
    url = "https://www.hamrick.com/files/vuex6498.tgz";
    sha256 = "sha256-JA2HzMIPT8x0uNPQWv7pHNnY5cYdL7ppmc2YyQW9lm8=";
  };

  nativeBuildInputs = [ autoPatchelfHook gnutar wrapGAppsHook ];
  buildInputs = [ glibc gtk3 ];

  dontStrip = true;

  installPhase = ''
    install -m755 -D vuescan $out/bin/vuescan
    mkdir -p $out/share/icons/hicolor/scalable/apps/
    mkdir -p $out/lib/udev/rules.d/
    mkdir -p $out/share/applications/
    cp vuescan.svg $out/share/icons/hicolor/scalable/apps/vuescan.svg
    cp vuescan.rul $out/lib/udev/rules.d/60-vuescan.rules
    ln -s ${desktopItem}/share/applications/* $out/share/applications
  '';

  meta = with lib; {
    homepage = "https://www.hamrick.com/about-vuescan.html";
    description = "Scanning software for film scanners";
    license = licenses.unfree;
    platforms = [ "x86_64-linux" ];
  };
}
```

My plugin package looks like:
```
{ lib, stdenv, fetchurl, autoPatchelfHook, rpm, cpio }:

let
  pname = "epson-v550-plugin";
  version = "2.30.4";
in stdenv.mkDerivation rec {
  name = "${pname}-${version}";

  src = fetchurl {
    urls = [
      "https://download2.ebz.epson.net/iscan/plugin/perfection-v550/rpm/x64/iscan-perfection-v550-bundle-${version}.x64.rpm.tar.gz"
      "https://web.archive.org/web/https://download2.ebz.epson.net/iscan/plugin/perfection-v550/rpm/x64/iscan-perfection-v550-bundle-${version}.x64.rpm.tar.gz"
    ];
    sha256 = "f8b3abf21354fc5b9bc87753cef950b6c0f07bf322a94aaff2c163bafcf50cd9";
  };

  nativeBuildInputs = [ autoPatchelfHook rpm ];

  installPhase = ''
    cd plugins
    ${rpm}/bin/rpm2cpio iscan-plugin-perfection-v550-*.x86_64.rpm | ${cpio}/bin/cpio -idmv
    mkdir -p $out/share
    mkdir -p $out/lib
    cp -r usr/share/* $out/share
    cp -r usr/lib64/* $out/lib
  '';

  meta = with lib; {
    homepage = "http://download.ebz.epson.net/dsc/search/01/search/?OSC=LX";
    description = "plugin files for epson perfection v550 scanner";
    license = licenses.epson;
    platforms = platforms.linux;
  };
}
```

And finally my config looks like:
```
hardware.sane.enable = true;
hardware.sane.extraBackends = [ pkgs.epkowa ];
services.udev.packages = [ pkgs.vuescan ];
environment.systemPackages = [ pkgs.epson-v550-plugin ];
system.activationScripts.iscanPluginLibraries = ''
  mkdir -p /usr/share/iscan
  mkdir -p /usr/lib/iscan
  ln -sf ${pkgs.epson-v550-plugin}/share/iscan/* /usr/share/iscan
  ln -sf ${pkgs.epson-v550-plugin}/lib/iscan/* /usr/lib/iscan
'';
```

Hope this is helpful!
