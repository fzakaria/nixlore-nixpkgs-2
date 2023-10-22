From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging requests] CrossOver
Date: Sun, 22 Oct 2023 03:36:35 +0000
Message-ID: <209545.c1773983852@nixpkgs.nixlore.dev>
In-Reply-To: <209545@nixpkgs.nixlore.dev>
References: <209545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-1773983852
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a go at trying to get the package to find `<nix-dir>/opt/cxoffice/license.txt` at `/etc/cxoffice/license.txt` and while it looks good running `ls -l result/opt/cxoffice` and running `cat result/opt/cxoffice/license.txt`,

~/crossover/result/opt/cxoffice/lib/python/crossoverui.py:1111 still fails to find the license.txt file...

Here is the updated script including the postInstall step that makes the link to `/etc/cxoffice`:
```sh
#!/usr/bin/env bash

if [ ! -e /etc/cxoffice/license.txt ]; then
    sudo unzip -d /etc/cxoffice ~/Downloads/crossover-linux-license.zip || exit
fi 

mkdir ~/crossover
cd ~/crossover || exit
cat <<EOF > default.nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.callPackage ./crossover.nix {}
EOF

# copied from https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-1650166979, then all $ replaced with \$
cat <<EOF > crossover.nix
{ lib
, stdenv
, fetchurl
, dpkg
, autoPatchelfHook
, makeWrapper
, pkgs
, steam
, wrapGAppsHook
, gobject-introspection
, glibc_multi
, gsettings-desktop-schemas
}:
let
  gds = gsettings-desktop-schemas;
  steam-run = (steam.override {
    extraPkgs = p: with p; [
    ];
    extraLibraries = p: with p; [
      gnutls
      openldap
      gmp
      openssl
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-ugly
      gst_all_1.gst-plugins-base
      libunwind
      sane-backends
      libgphoto2
      openal
      apulse

      libpcap
      sane-backends
      ocl-icd
      libxcrypt-legacy
    ];
  }).run;

  version = "22.1.1-1";

in

stdenv.mkDerivation rec {
  pname = "crossover";
  inherit version;

  buildInputs = [
    steam-run
    pkgs.gtkdialog
    pkgs.gtk3
    pkgs.vte
    (pkgs.python3.withPackages (p: with p; [
      pygobject3
      gst-python
      dbus-python
      pycairo
    ]))
  ];

  src = fetchurl {
    url = "https://media.codeweavers.com/pub/crossover/cxlinux/demo/crossover_\${version}.deb";
    sha256 = "sha256-0HRqCVJcqgbp3gXkuAEwl7EKS8lGv2+Gc5FhixRARxs=";
  };

  nativeBuildInputs = [
    glibc_multi
    # autoPatchelfHook
    wrapGAppsHook
    gobject-introspection
    makeWrapper
    dpkg
  ];
  autoPatchelfIgnoreMissingDeps = [
    "libpcap.so.0.8"
    "libcapi20.so.3"
  ];

  unpackCmd = "dpkg -x \$src source";

  preFixup = ''
    makeWrapperArgs+=("''\${gappsWrapperArgs[@]}")
  '';

  installPhase = ''
    mkdir -p \$out/opt
    mv opt/* \$out/opt/

    mv usr \$out/usr

    makeWrapper \${steam-run}/bin/steam-run \$out/bin/crossover \
      --add-flags \$out/opt/cxoffice/bin/crossover \
      --set-default GSETTINGS_SCHEMA_DIR "\${gds}/share/gsettings-schemas/\${gds.pname}-\${gds.version}/glib-2.0/schemas"

    runHook preFixup
    runHook postInstall
  '';

  # Added post Install to replace out/opt/cxoffice with a symlink to /etc/cxoffice on the host
  postInstall = ''
    rmdir \$out/opt/cxoffice/etc
    ln -s /etc/cxoffice/license.txt \$out/opt/cxoffice
    ln -s /etc/cxoffice \$out/opt/cxoffice/etc
  '';

  meta = with lib; {
    description = "Run your Windows® app on MacOS, Linux, or ChromeOS";
    maintainers = with maintainers; [ yswtrue ];
    license = licenses.gpl3Only;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
  };
}
EOF

NIXPKGS_ALLOW_UNFREE=1 nix-build
./result/bin/crossover # Run it
```
