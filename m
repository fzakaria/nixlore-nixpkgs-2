From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Spoofax
Date: Sat, 04 Mar 2023 16:04:43 +0000
Message-ID: <126608.c1454787686@nixpkgs.nixlore.dev>
In-Reply-To: <126608@nixpkgs.nixlore.dev>
References: <126608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126608#issuecomment-1454787686
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above doesn't quite seem to work. There are still errors when creating a new project. Instead I'm successfully using this `shell.nix` now:
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "simple-x11-env";
  targetPkgs = pkgs: (with pkgs;
    [ udev
      alsa-lib
      glib
      xorg.libX11
      xorg.libXext
      xorg.libXrender
      xorg.libXtst
      xorg.libXi
      alsaLib    
      libsecret
      gtk3
      adoptopenjdk-hotspot-bin-8
    ]);
  runScript = "./eclipse";
}).env
```
I can confirm this works on the eclipse bundle without bundled JRE. I don't know if it works with the bundles that include JRE.
