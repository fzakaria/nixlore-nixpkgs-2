From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monero 0.17.1.9 -> 0.17.2.1
Date: Fri, 30 Apr 2021 12:02:41 +0000
Message-ID: <121120.c830046159@nixpkgs.nixlore.dev>
In-Reply-To: <121120@nixpkgs.nixlore.dev>
References: <121120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121120#issuecomment-830046159
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least GUI and monerod start with this, so it should be a good starting point:
```nix
{ pkgs ? (import <nixpkgs> {}), ... }:

with pkgs;

stdenv.mkDerivation rec {
  pname = "monero_custom";
  version = "0.17.2.1";

  src = fetchurl {
    url = "https://downloads.getmonero.org/gui/monero-gui-linux-x64-v0.17.2.1.tar.bz2";
    # Check out latest name and hash from https://github.com/monero-project/monero-gui/releases
    sha256 = "72dfca40797201604a6b2fb97935037f62d3153360695cf732dee3d12e167da3";
  };

  preFixup =
    let
      # We prepare our library path in the let clause to avoid it become part of the input of mkDerivation
      #
      # List library dependencies:
      # nix-build test.nix && ldd result/bin/monero-wallet-gui
      #
      # List possible source packages for `not found` libraries:
      # nix-locate -1 -w lib/libudev.so.1
      libPath = stdenv.lib.makeLibraryPath [
        libudev.out                 # libudev.so.1
        libglvnd.out                # libGL.so.1
        glib.out                    # libglib-2.0.so.0
        xlibs.libX11.out            # libX11-xcb.so.1
        xlibs.libxcb.out            # libxcb.so.1
        xlibs.xcbutilwm.out         # libxcb-icccm.so.4
        xlibs.xcbutilimage.out      # libxcb-image.so.0
        xlibs.xcbutilkeysyms.out    # libxcb-keysyms.so.1
        xlibs.xcbutilrenderutil.out # libxcb-render-util.so.0
        libxkbcommon.out            # libxkbcommon-x11.so.0
      ];
    in ''
      patch_and_check () {
        patchelf \
          --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
          --set-rpath "${libPath}" \
          $out/$1
        if ldd $out/$1 | grep -q "not found" ; then
          echo Some Shared Libraries missing:
          ldd $out/$1 | grep "not found"
          exit 1
        fi
      }
      patch_and_check bin/monero-wallet-gui
      patch_and_check daemon/monerod
      '';

  # Let's not put monerod to bin so that it doesn't pop up everywhere
  installPhase = ''
    mkdir -p $out/bin
    mv monero-wallet-gui $out/bin
    mkdir -p $out/daemon
    mv monerod $out/daemon
  '';
}
```
