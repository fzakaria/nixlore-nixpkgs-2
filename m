From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Mon, 04 Sep 2023 14:14:40 +0000
Message-ID: <161431.c1705345024@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1705345024
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lxd` is now a wrapper around `lxd-unwrapped` so the snippet above will no longer work. An (untested) solution could be

```nix
virtualisation = {
    lxd = {
      enable = true;
      package =
        pkgs.lxd.override {
          lxd-unwrapped = pkgs.lxd-unwrapped.overrideAttrs (
            oldAttrs: {
              postPatch = ''
                ${oldAttrs.postPatch}
                substituteInPlace lxd/instance/drivers/driver_lxc.go \
                  --replace "nvidia-container-cli" "${libnvidia-container}/bin/nvidia-container-cli"
              '';
            }
          )
        };
    };
```

Or you can overlay to update `lxd-unwrapped`
