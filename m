From: "dtb11288" <dtb11288@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: surfshark-vpn-gui
Date: Mon, 26 Jun 2023 03:14:11 +0000
Message-ID: <238907.c1606529901@nixpkgs.nixlore.dev>
In-Reply-To: <238907@nixpkgs.nixlore.dev>
References: <238907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238907#issuecomment-1606529901
X-GitHub-Login: dtb11288
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RMED24 thanks, but I don't think (or know) that the point.
I finally understand a little bit more and made it able to find all the linked libraries

```
{
  description = "A flake for building Surfshark VPN";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.05";

  outputs = { self, nixpkgs }:
  let
    version = "1.4.3-1762";
  in
  {
    defaultPackage.x86_64-linux =
      # Notice the reference to nixpkgs here.
      with import nixpkgs { system = "x86_64-linux"; };
      stdenv.mkDerivation {
        name = "surfshark-${version}";
        src = pkgs.fetchurl {
          url = "https://ocean.surfshark.com/debian/pool/main/s/surfshark/surfshark_${version}_amd64.deb";
          sha256 = "sha256-3Jdg2qAXyDwOgPKNC2jGHpdteKDUbNGf17es1HpdfeU=";
        };

        dontConfigure = true;
        dontBuild = true;

        nativeBuildInputs = [
          dpkg
        ];

        preFixup = let
          libPath = lib.makeLibraryPath [
            alsa-lib
            gtk3
            nss
            mesa
            nspr
            glib
            atk
            cups
            dbus
            xorg.xrandr
            xorg.libX11
            xorg.libXrandr
            xorg.libXfixes
            xorg.libXdamage
            xorg.libxcb
            xorg.libXext
            xorg.libXcomposite
            libxkbcommon
            at-spi2-core
            libdrm
            cairo
            pango
            expat
          ];
        in
          ''
            patchelf \
              --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
              --set-rpath "$out/bin:${libPath}" \
              $out/bin/surfshark
          '';

        unpackPhase = ''
          dpkg -x $src unpacked
        '';

        # Extract and copy executable in $out/bin
        installPhase = ''
          mkdir -p $out/bin
          cp -r unpacked/* $out/
          mv $out/usr/* $out/
          mv $out/opt/Surfshark/* $out/bin/
          # TODO do a sed command here for systemd script
          rm -rf $out/usr
          rm -rf $out/opt
          rm -rf $out/etc # Don't need init.d files
        '';

        dontStrip = true;

        meta = with lib; {
          description = "Surfshar VPN CLI";
          homepage = "https://surfshark.com";
          license = licenses.unfree;
          maintainers = [ "binh" ];
          platforms = [ "x86_64-linux" ];
        };
      };

  };
}
```

But when running it throws another issue, I guess something related to some moved resources

```
[67280:0626/101402.433738:FATAL:spawn_subprocess.cc(221)] posix_spawn: No such file or directory (2)
zsh: trace trap (core dumped)  nix run --impure
```
