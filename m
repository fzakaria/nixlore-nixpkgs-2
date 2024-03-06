From: "ketgg" <ketgg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Qt 6
Date: Wed, 06 Mar 2024 16:23:05 +0000
Message-ID: <108008.c1981257116@nixpkgs.nixlore.dev>
In-Reply-To: <108008@nixpkgs.nixlore.dev>
References: <108008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108008#issuecomment-1981257116
X-GitHub-Login: ketgg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilya-fedin Found it! its `xcb-util-cursor`now its working thanks!

For anyone in future who is looking to install Qt through its installer and new to nix here are the steps I followed:

* Create shell.nix with this content in it:
```
{ pkgs ? import <nixpkgs> {}, command }:

(pkgs.buildFHSUserEnv {
  name = "qt6-dev";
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
      xcb-util-cursor # libxcb-cursor.so.0
      zstd # libzstd.so.1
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
      libXinerama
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
    export QT_DEBUG_PLUGINS=1
    export QML_DISABLE_DISK_CACHE=1
    export QT_SCALE_FACTOR=2
    export PATH="$HOME/Qt/Tools/QtCreator/bin:$HOME/Qt:$PATH"
  '';
  runScript = command;
}).env
```
* Run `nix-shell shell.nix --argstr command <bash|zsh>`
* Install Qt using its online installer `./qt-unified-linux-x64-4.7.0-online.run`
* Once done you should be able to launch QtCreator by running `qtcreator`

If you are not in nix-shell you can launch it by running `nix-shell shell.nix --argstr command qtcreator`
