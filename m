From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Sat, 25 Feb 2023 15:09:18 +0000
Message-ID: <161431.c1445138999@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1445138999
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time a while back trying to get this to work, and I have something which successfully gets `nvidia-smi` working inside of a ubuntu lxd container in NixOS:
```nix
{ config, pkgs, ... }:
let
  libnvidia-container = with pkgs; callPackage "${nixpkgs}/pkgs/applications/virtualization/libnvidia-container" { };
in
{
  systemd.services.lxd = {
    environment =
      let
        path = pkgs.lib.makeBinPath
          (with pkgs; [ which libnvidia-container util-linux ]);
        hook =
          (
            pkgs.srcOnly {
              name = "lxc-hooks";
              src = "${pkgs.lxc}/share/lxc/hooks";
              nativeBuildInputs = [ pkgs.makeWrapper ];
            }
          ).overrideAttrs (
            oldAttrs: rec {
              installPhase = ''
                ${oldAttrs.installPhase}
                wrapProgram $out/nvidia --prefix PATH : ${path}
              '';
            }
          );
      in
      {
        LXD_LXC_HOOK = "${hook}";
      };
  };

  virtualisation = {
    lxd = {
      enable = true;
      package =
        (
          pkgs.lxd.overrideAttrs (
            oldAttrs: {
              postPatch = ''
                ${oldAttrs.postPatch}
                substituteInPlace lxd/instance/drivers/driver_lxc.go \
                  --replace "nvidia-container-cli" "${libnvidia-container}/bin/nvidia-container-cli"
              '';
            }
          )
        );
    };
    lxc.lxcfs.enable = true;
  };
}
```
Note that putting this into a file and including it in your `imports` won't work, since `nixpkgs` needs to come from somewhere. I use flakes, so pass in the `nixpkgs` from the inputs, but if you don't use flakes `<nixpkgs>` should work.

This probably should be all included in the lxd module so people can just toggle this on and off, but I don't have a bunch of time working on this, so please feel free to take this and create a PR!
