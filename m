From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 19.3.3 -> 19.3.5
Date: Sun, 21 Jun 2020 06:55:43 +0000
Message-ID: <90559.c647087447@nixpkgs.nixlore.dev>
In-Reply-To: <90559@nixpkgs.nixlore.dev>
References: <90559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90559#issuecomment-647087447
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how I'd switch drivers in NixOS config:
```nix
{
  imports = [ # you'd typically add this part next to your other imports
    
    (let mkDrivers = pkgs: (pkgs.mesa.overrideAttrs (a_: rec {
          branch = "19.3";
          version = "${branch}.5";
          src = pkgs.fetchurl {
            urls = [
              "ftp://ftp.freedesktop.org/pub/mesa/mesa-${version}.tar.xz"
              "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
              "ftp://ftp.freedesktop.org/pub/mesa/older-versions/${branch}.x/${version}/mesa-${version}.tar.xz"
              "https://mesa.freedesktop.org/archive/mesa-${version}.tar.xz"
            ];
            sha256 = "1dn6975sj25kx6a6x5054ql27lqlshkp5m8cg8nwhwdranq9b600";
          };
        })).drivers;
      in { pkgs, ... }: {
        hardware.opengl = {
          package = mkDrivers pkgs;
          package32 = mkDrivers pkgs.pkgsi686Linux;
        };
      }
    )

  ];
}
```
_This should only rebuild one or two mesas, nothing else &ndash; depending on whether you use 32-bit OpenGL._

EDIT: when you `nixos-rebuild switch`, systemd will immediately switch the symlinks, but I expect most applications will need to get restarted to use the different OpenGL.
