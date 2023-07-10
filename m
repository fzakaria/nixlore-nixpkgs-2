From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Mon, 10 Jul 2023 16:21:02 +0000
Message-ID: <241992.c1629287279@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1629287279
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems to run with:

```nix
{ lib, mkDerivation, fetchurl, makeFontsConf, appimageTools
, qtbase, qtsvg, qtmultimedia, qtwebsockets, qtimageformats
, autoPatchelfHook, desktop-file-utils, imagemagick
, twemoji-color-font, xorg, libsodium, libopus, libGL, alsa-lib, gtk3, gnome, nss, mesa, icu }:

let
  pname = "beeper";
  version = "3.62.20";
  name = "beeper";
  nameExecutable = pname;
  src = fetchurl {
      url = "https://download.beeper.com/linux/appImage/x64";
      sha256 = "5389e24ff3cef9acc6f137d24d37e9ef319c865ef81fa3337d407f927f087e31";
      name = "${pname}-${version}.AppImage";
  };
  appimageContents = appimageTools.extractType2 { inherit name src; };
in
appimageTools.wrapType2 {
  inherit name src;

  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs);

  meta = with lib; {
    description = "Beeper is a universal chat app. With Beeper, you can send and receive messages to friends, family and colleagues on many different chat networks.";
    homepage = "https://beeper.com";
    license = licenses.unfreeRedistributable;
    maintainers = with maintainers; [ jshcmpbll ];
    platforms = [ "x86_64-linux" ];
  };
}
```

I used the anytype package as a reference.
