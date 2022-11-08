From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Qt 6
Date: Tue, 08 Nov 2022 08:23:51 +0000
Message-ID: <108008.c1306815697@nixpkgs.nixlore.dev>
In-Reply-To: <108008@nixpkgs.nixlore.dev>
References: <108008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108008#issuecomment-1306815697
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where to put it, but if anyone needs to use Qt's provided installer, you can use this FHS setup:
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
      lzma
      freetype
      libkrb5
      gdb
      pkg-config
      gcc
      bintools
      git
      ccache
      clang-tools_14
      # Any additional deps
    ]) ++ (with pkgs.xorg;
    [
      setxkbmap
      libX11.dev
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
Usage:
```
nix-shell <path to nix file above> --argstr command <bash|zsh|qtcreator|MaintainanceTool>
```
Hope it helps anyone.
