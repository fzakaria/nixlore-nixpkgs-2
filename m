From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Sun, 11 Feb 2024 04:51:24 +0000
Message-ID: <161431.c1937424875@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1937424875
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, since the LXD nixos module points to `lxd` instead of `lxd-unwrapped`, you need to make sure to correctly override things in a slightly different way:
```nix
  virtualisation = {
    lxd = {
      enable = true;
      package = pkgs.lxd.override {
        lxd-unwrapped = pkgs.lxd-unwrapped.overrideAttrs (
          oldAttrs: {
            postPatch = ''
              ${oldAttrs.postPatch}

              substituteInPlace lxd/instance/drivers/driver_lxc.go \
                --replace "nvidia-container-cli" "${libnvidia-container}/bin/nvidia-container-cli"
            '';
          }
        );
      };
    };
    lxc.lxcfs.enable = true;
  };
```
