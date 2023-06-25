From: "dtb11288" <dtb11288@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: surfshark-vpn-gui
Date: Sun, 25 Jun 2023 08:29:18 +0000
Message-ID: <238907.c1605931107@nixpkgs.nixlore.dev>
In-Reply-To: <238907@nixpkgs.nixlore.dev>
References: <238907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238907#issuecomment-1605931107
X-GitHub-Login: dtb11288
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm new to nix, I'm trying to work on the same page but hasn't work yet.
this is the current flake script:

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
      stdenv.mkDerivation rec {
        minorversion = 1;
        name = "surfshark-${version}";
        src = pkgs.fetchurl {
          url = "https://ocean.surfshark.com/debian/pool/main/s/surfshark/surfshark_${version}_amd64.deb";
          sha256 = "sha256-3Jdg2qAXyDwOgPKNC2jGHpdteKDUbNGf17es1HpdfeU=";
        };

        nativeBuildInputs = [
          autoPatchelfHook
          dpkg
        ];

        # Required at running time
        buildInputs = with pkgs; [
          alsa-lib
          gtk3
          nss
          mesa
        ];

        libPath = lib.makeLibraryPath buildInputs;

        unpackPhase = ''
          dpkg -x $src unpacked
        '';

        # Extract and copy executable in $out/bin
        installPhase = ''
          mkdir -p $out/bin
          cp -R unpacked/* $out/
          mv $out/usr/* $out/
          mv $out/opt/Surfshark/* $out/bin/
          # TODO do a sed command here for systemd script
          rm -rf $out/usr
          rm -rf $out/etc # Don't need init.d files
        '';

        dontConfigure = true;
        dontBuild = true;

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

And a weird result:

```
/bin/sh: line 1: id: command not found
/bin/sh: line 1: ps: command not found
/bin/sh: line 1: tr: command not found
/bin/sh: line 1: which: command not found
[8942:0625/152655.879165:ERROR:gpu_init.cc(521)] Passthrough is not supported, GL is disabled, ANGLE is
[0625/152655.886899:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0625/152655.887183:ERROR:process_memory_range.cc(75)] read out of range
[0625/152655.931670:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0625/152655.931947:ERROR:process_memory_range.cc(75)] read out of range
zsh: trace trap (core dumped)  ./result/bin/surfshark
```
