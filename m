From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Wed, 08 Sep 2021 16:02:47 +0000
Message-ID: <136224.c915368033@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-915368033
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting the same error as OP, but just now I updated my flake and now I'm getting

```shell
$ sudo nixos-rebuild switch --flake .
building the system configuration...
error: undefined variable 'nvidiaSettings'

       at /nix/store/0lrz7njdb4dicrx2mwqjjf989far0imf-source/nixos/modules/hardware/video/nvidia.nix:292:20:

          291|     environment.systemPackages = [ nvidia_x11.bin ]
          292|       ++ optionals nvidiaSettings [ nvidia_x11.settings ]
             |                    ^
          293|       ++ optionals nvidiaPersistencedEnabled [ nvidia_x11.persistenced ];
(use '--show-trace' to show detailed location information)
```

```shell
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```json
{
    "unstable": {
      "locked": {
        "lastModified": 1630140382,
        "narHash": "sha256-ntXepAHFlAEtaYIU5EzckRUODeeMgpu1u2Yug+4LFNc=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "08ef0f28e3a41424b92ba1d203de64257a9fca6a",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    }
}
```

Here's the [`configuration.nix`](https://github.com/cideM/dotfiles/blob/master/hosts/nixos/configuration.nix) but I don't have a whole lot of nvidia settings:

```shell
~/dotfiles on master
$ rg nvidia
hosts/nixos/configuration.nix
100:    videoDrivers = [ "nvidia" ];
```
