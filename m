From: "dtb11288" <dtb11288@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: surfshark-vpn-gui
Date: Mon, 03 Jul 2023 06:16:18 +0000
Message-ID: <238907.c1617427438@nixpkgs.nixlore.dev>
In-Reply-To: <238907@nixpkgs.nixlore.dev>
References: <238907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238907#issuecomment-1617427438
X-GitHub-Login: dtb11288
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using buildFHSUserEnv, I can pass through those missing commands, but still unable to run it.
```
{
  description = "A flake for building Surfshark VPN";
  outputs = { self, nixpkgs }:
  {
    defaultPackage.x86_64-linux =
      # Notice the reference to nixpkgs here.
      with import nixpkgs { system = "x86_64-linux"; };
      let
        pname = "surfshark";
        version = "1.4.3-1762";

        surfsharkBase = stdenv.mkDerivation {
          inherit pname version;
          src = pkgs.fetchurl {
            url = "https://ocean.surfshark.com/debian/pool/main/s/surfshark/surfshark_${version}_amd64.deb";
            sha256 = "sha256-3Jdg2qAXyDwOgPKNC2jGHpdteKDUbNGf17es1HpdfeU=";
          };

          dontConfigure = true;
          dontBuild = true;

          nativeBuildInputs = [
            autoPatchelfHook
            dpkg
          ];

          buildInputs = with pkgs; [
            glibc
            alsa-lib
            gtk3
            nss
            mesa
            nspr
          ];

          unpackPhase = ''
            dpkg -x $src unpacked
          '';

          # Extract and copy executable in $out/bin
          installPhase = ''
            mkdir -p $out
            cp -r unpacked/* $out/
            mv $out/usr/* $out/
            mv $out/opt/Surfshark $out/bin
            # TODO do a sed command here for systemd script
            rm -rf $out/usr
            rm -rf $out/opt
            rm -rf $out/etc # Don't need init.d files
          '';
        };
      in
      buildFHSUserEnv {
        name = "surfshark";
        targetPkgs = pkgs:
          with pkgs; [
            surfsharkBase
            coreutils
            procps
            zsh
            which
            iputils
          ];

        runScript = "${surfsharkBase}/bin/surfshark";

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

[51:0703/131327.600162:ERROR:gpu_init.cc(521)] Passthrough is not supported, GL is disabled, ANGLE is
[0703/131327.600613:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0703/131327.600669:ERROR:process_memory_range.cc(75)] read out of range
[0703/131327.606847:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0703/131327.606876:ERROR:process_memory_range.cc(75)] read out of range
Trace/breakpoint trap (core dumped)

```

I give up for now.
