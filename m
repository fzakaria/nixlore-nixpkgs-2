From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging requests] CrossOver
Date: Mon, 24 Jul 2023 15:04:39 +0000
Message-ID: <209545.c1648088304@nixpkgs.nixlore.dev>
In-Reply-To: <209545@nixpkgs.nixlore.dev>
References: <209545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-1648088304
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the derivation, I think maybe I need to add the 32-bit library manually, `lib.makeLibraryPath` seems only get the 64-bit path.

```nix
{ lib
, stdenv
, fetchurl
, dpkg
, autoPatchelfHook
, makeWrapper
, pkgs
, steam-run
, wrapGAppsHook
, gobject-introspection
, glibc_multi
, pkgsi686Linux
}:
let
  libraries = with pkgs; [
    gst_all_1.gstreamer
    alsa-lib
    glibc
    freetype
    libpng
    zlib
    lcms
    libGL
    glui
    libpcap
    openssl
    gtkdialog
    gtk3
    perl
    xorg.libICE
    xorg.libSM
    xorg.libX11
    xorg.libXext
    xorg.libXi
    xorg.libXcursor
    xorg.libXrandr
    gdk-pixbuf-xlib
    cups
    dbus




    pkgsi686Linux.gst_all_1.gstreamer
    pkgsi686Linux.openssl
    pkgsi686Linux.alsa-lib
    pkgsi686Linux.glibc
    pkgsi686Linux.glib
    pkgsi686Linux.freetype
    pkgsi686Linux.libpng
    pkgsi686Linux.zlib
    pkgsi686Linux.lcms
    pkgsi686Linux.libGL
    pkgsi686Linux.glui
    pkgsi686Linux.libxml2
    pkgsi686Linux.mpg123

    (python3.withPackages (p: with p; [
      pygobject3 gst-python dbus-python pycairo
    ]))

    pango
    glib
    vte

    desktop-file-utils
    sane-backends
    ocl-icd
    libunwind
    libxcrypt-legacy
    libgphoto2
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    openal
    apulse
    fontconfig
    gnutls
    gsm
    libexif
    openldap
    pulseaudio
    xorg.libXcomposite
    xorg.libXinerama
    libxml2
    libxslt
    xorg.libXxf86vm
    xorg.libXxf86dga
    mpg123
    nss_latest
    sane-frontends
    sane-backends
    v4l-utils

  ] ;
  version = "22.1.1-1";

in

stdenv.mkDerivation rec {
  pname = "crossover";
  inherit version;

  src = fetchurl {
    url = "https://media.codeweavers.com/pub/crossover/cxlinux/demo/crossover_${version}.deb";
    sha256 = "sha256-0HRqCVJcqgbp3gXkuAEwl7EKS8lGv2+Gc5FhixRARxs=";
  };

  nativeBuildInputs = [
    glibc_multi
    autoPatchelfHook
    wrapGAppsHook
    gobject-introspection
    makeWrapper
    dpkg
  ];
  autoPatchelfIgnoreMissingDeps = [
    "libpcap.so.0.8"
    "libcapi20.so.3"
  ];
  buildInputs = libraries;

  unpackCmd = "dpkg -x $src source";

  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';

  installPhase = ''
    mkdir -p $out/opt
    mv opt/* $out/opt/

    mv usr $out/usr
    makeWrapper $out/opt/cxoffice/bin/crossover $out/bin/crossover \
      --prefix PATH : "${lib.makeBinPath libraries}" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}" \
      --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${pname}" \
      --prefix XDG_DATA_DIRS : "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" \
      --prefix XDG_DATA_DIRS : "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"

    runHook preFixup
    runHook postInstall
  '';

  meta = with lib; {
    description = "Run your Windows® app on MacOS, Linux, or ChromeOS";
    maintainers = with maintainers; [ yswtrue ];
    license = licenses.gpl3Only;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
  };
}
```
