From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: fix (noscript) extension startup
Date: Sat, 07 Nov 2020 10:12:45 +0000
Message-ID: <102622.c723426923@nixpkgs.nixlore.dev>
In-Reply-To: <102622@nixpkgs.nixlore.dev>
References: <102622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102622#issuecomment-723426923
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got the original TBB running in `nix-shell` via a `FHSUserEnv` using this expression (I just copied the dependencies from the `tor-browser-bundle-bin` package, not sure if all of them are strictly required in this case); I will try running it for a while to see how it behaves.
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "tbb-env";
  targetPkgs = pkgs: (with pkgs;
    [ udev
      zlib
      alsaLib
      curl
      gnutar
      gtk3
      atk
      cairo
      dbus
      dbus-glib
      fontconfig
      freetype
      gdk-pixbuf
      glib
      gtk3
      xorg.libxcb
      xorg.libX11
      xorg.libXext
      xorg.libXrender
      xorg.libXt
      pango
      libpulseaudio
      apulse
      # Media support (implies audio support)
      ffmpeg_3

      gmp

      python27
    ]);
  runScript = "bash";
}).env
```
