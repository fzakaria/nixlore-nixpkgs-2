From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86videoamdgpu: 21.0.0 -> 23.0.0
Date: Sun, 26 Feb 2023 14:26:50 +0000
Message-ID: <218433.c1445374947@nixpkgs.nixlore.dev>
In-Reply-To: <218433@nixpkgs.nixlore.dev>
References: <218433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218433#issuecomment-1445374947
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works, cursor is visible.

Notable difference to modesetting driver. With amdgpu xorg driver some apps are scaled as defined in nixos configuration. With xorg driver modesetting some apps do not scale.

Configuration snippet:
```
  services.xserver = {
    enable = true;
    videoDrivers = ["amdgpu"];

    # Enable the KDE Plasma Desktop Environment.
    displayManager.sddm.enable = true;
    desktopManager.plasma5.enable = true;

    # Configure keymap in X11
    layout = "si";
    xkbVariant = "";

    # hidpi
    dpi = 120;
  };
```
The apps running in following FHS don't scale with modesetting driver while under amdpu xorg driver they do:
```
{ pkgs ? import <nixpkgs> {}, command }:

(pkgs.buildFHSUserEnv {
  name = "Qt6-env";
  targetPkgs = pkgs: (with pkgs;
    [
      cacert
      alsa-lib
      libdrm
      libpulseaudio
      udev
      which
      libglvnd.dev
      libxkbcommon.dev
      nss
      libevdev
      nspr
      expat
      fontconfig
      bzip2
      dbus
      zlib
      glib
      pcre2.dev
      libpng.dev
      libcap.dev
      libgcrypt.dev
      zstd.dev
      lz4.dev
      libgpg-error.dev
      brotli.dev
      keyutils.dev
      lzma.dev
      freetype
      libkrb5
      gdb
      pkg-config
      gcc
      bintools
      git
      ccache
      clang-tools_14
      # Dev deps
      libyaml
      ffmpeg
    ]) ++ (with pkgs.xorg;
    [
      setxkbmap
      libX11.dev
      libXau.dev
      libXdmcp.dev
      libXcursor
      libXrandr
      libXext
      libxcb.dev
      xcbutilimage
      xcbutilkeysyms
      xcbutilrenderutil
      xcbutilwm
      libXcomposite
      libXdamage
      libXtst
      libXi
      libXfixes
      libXrender
      libxshmfence
      libxkbfile
      xf86inputevdev
    ]);
  profile = ''
    unset QT_PLUGIN_PATH
    unset QTWEBKIT_PLUGIN_PATH
    unset QML2_IMPORT_PATH
    export QML_DISABLE_DISK_CACHE=1
    export PATH="$HOME/Qt/Tools/QtCreator/bin:$HOME/Qt:$PATH"
  '';
  runScript = command;
}).env
```
This is unrelated with pull request but with modesetting driver.
