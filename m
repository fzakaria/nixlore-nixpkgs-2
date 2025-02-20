From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphic Tablet VEIKK Linux Driver
Date: Thu, 20 Feb 2025 03:26:49 +0000
Message-ID: <90581.c2670373413@nixpkgs.nixlore.dev>
In-Reply-To: <90581@nixpkgs.nixlore.dev>
References: <90581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90581#issuecomment-2670373413
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use 
```
# WARNING: if you want to install this driver for the Veikk, make sure to either run it as root (to avoid issues with udev rules)
# or (to get udev rule loaded) to add it in `services.udev.packages. For now, all models seems to use the same file, but in case of doubt double check here
# https://www.veikk.com/support/download.html
# Make sure to run a single instance.
{ stdenv, lib, fetchurl, dpkg, libusb1, autoPatchelfHook, libGL, glib, fontconfig, libXi, libX11, libXrandr, dbus, makeWrapper, xkeyboard_config }:
stdenv.mkDerivation rec {
  name = "veikk-driver-gui-${version}";
  version = "3.5.8-3";

  # This is like 20M, so it can take some time
  src = fetchurl {
    url = "https://veikk.com/image/catalog/Software/vktablet-3.5.8-3.x86_64-1.deb?v=1736145279";
    sha256 = "sha256-plvYt3sjMnhXPvtGSJR4h/UpP6AGDegEQyF7u3bkYQs=";
  };

  buildInputs = [ dpkg libusb1 autoPatchelfHook libGL stdenv.cc.cc.lib glib libX11 libXi libXrandr dbus fontconfig makeWrapper xkeyboard_config];

  unpackPhase = ''
    echo "Unpacking";
    dpkg -x "$src" .
  '';

  installPhase = ''
    mkdir -p $out
    mv usr/lib $out/opt # contains the main executable
    mv usr/share $out/share # Contains the desktop file
    mv lib $out/lib # Contains udev rules
    substituteInPlace $out/share/applications/vktablet.desktop \
      --replace "Exec=/usr/lib/vktablet/vktablet" "Exec=$out/opt/vktablet/vktablet" \
      --replace "Icon=/usr/lib/vktablet/vktablet.png" "Icon=$out/opt/vktablet/vktablet.png"
    makeWrapper $out/opt/vktablet/vktablet $out/bin/vktablet \
      --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb"
  '';

  meta = {
    description = "Official drivers for Veikk tablets (provides pen configuration, pressure map, key mapping, screen mapping...)";
    homepage = "https://www.veikk.com/support/download.html";
    license = lib.licenses.unfree; # Supposed to be open source (GPL), but source can't be found online even when requested by users.
    maintainers = [ lib.maintainers.tobiasBora ];
    platforms = lib.platforms.linux;
  };
}
```
and got
```
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
Qt: Failed to create XKB context!
Use QT_XKB_CONFIG_ROOT environmental variable to provide an additional search path, add ':' as separator to provide several search paths and/or make sure that XKB configuration data directory contains recent enough contents, to update please see http://cgit.freedesktop.org/xkeyboard-config/ .
zsh: segmentation fault (core dumped) 
```
