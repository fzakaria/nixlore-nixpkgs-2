From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphic Tablet VEIKK Linux Driver
Date: Tue, 19 Apr 2022 16:49:28 +0000
Message-ID: <90581.c1102871727@nixpkgs.nixlore.dev>
In-Reply-To: <90581@nixpkgs.nixlore.dev>
References: <90581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90581#issuecomment-1102871727
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weikk provides now official drivers. I don't have time right now to submit a PR, but here is what I used successfully. To use it, just install as a regular program. In case you want to try it locally, run it as root or it won't recognize the device (need for udev rules to be loaded)
`veikk_driver.nix`:

```
# WARNING: if you want to install this driver for the Veikk, make sure to either run it as root (to avoid issues with udev rules)
# or (to get udev rule loaded) to add it in `services.udev.packages. For now, all models seems to use the same file, but in case of doubt double check here
# https://www.veikk.com/support/download.html
# Make sure to run a single instance.
{ stdenv, lib, fetchurl, dpkg, libusb, autoPatchelfHook, libGL, glib, fontconfig, libXi, libX11, dbus, makeWrapper, xkeyboard_config }:
stdenv.mkDerivation rec {
  name = "-${version}";
  version = "";

  # This is like 20M, so it can take some time
  src = fetchurl {
    url = "https://www.veikk.com/upload/file/20211217/vktablet-1.0.3-2-x86_64.deb";
    sha256 = "sha256-UcjWqVcnCPhfaHGFWJc/LmQspSpeU8rfy3U5VJ55sRg=";
  };

  buildInputs = [ dpkg libusb autoPatchelfHook libGL stdenv.cc.cc.lib glib libX11 libXi dbus fontconfig makeWrapper xkeyboard_config];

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
      --set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb
  '';
  
  meta = {
    description = "Official drivers for Veikk tablets (provides pen configuration, pressure map, key mapping, screen mapping...)";
    homepage = https://www.veikk.com/support/download.html;
    license = lib.licenses.unfree; # Supposed to be open source (GPL), but source can't be found online even when requested by users.
    maintainers = [ lib.maintainers.tobiasBora ];
    platforms = lib.platforms.linux;
  };
}
```

`veikk.nix` (then `import ./veikk.nix` from `configuration.nix`):
```
{ config, pkgs, ... } :
let veikk_driver = (pkgs.callPackage ./veikk_driver.nix {});
in
{
  environment.systemPackages = [ veikk_driver ];
  # Add udev rules... otherwise you will need root to install the driver.
  services.udev.packages = [ veikk_driver ];
}
```
this should provide a `vktablet` executable and entry in the application menu (.desktop). A widget will appear in the systray:

![image](https://user-images.githubusercontent.com/2164118/164116024-140877dc-15bf-4053-9834-a77878411ce3.png)

and you can configure what you like:

![image](https://user-images.githubusercontent.com/2164118/164116062-8d8ee7ee-d5ff-43e5-85b7-c0a6a74ec94d.png)

![image](https://user-images.githubusercontent.com/2164118/164116090-0b9c3aa7-1c19-4e4b-bee3-74479540ed14.png)

![image](https://user-images.githubusercontent.com/2164118/164116154-e85cbea3-c6e7-4b25-a82e-55c839e184fc.png)
