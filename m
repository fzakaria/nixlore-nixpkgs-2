From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra jobs should more predictably import nixpkgs so that cache hits collide with flake imports
Date: Tue, 21 Dec 2021 11:44:44 +0000
Message-ID: <151534.c998712002@nixpkgs.nixlore.dev>
In-Reply-To: <151534@nixpkgs.nixlore.dev>
References: <151534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151534#issuecomment-998712002
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually it is Nixos/nix#3442:

from hydra:
```
❯ nix path-info -r /nix/store/c808x3ijv9kllxv1yym7zjdsk860zzvg-netboot | grep nixos-system
/nix/store/xj4s8wl52p7nmdrnpy3d0jahi6bapcbf-nixos-system-nixos-22.05pre339470.d87b72206aa
``` 

from local flake usage:
```
❯ nix path-info --json .#test.aarch64-linux |& rg nixos-system                                                                                                                                                              
  /nix/store/wqn1xm3l0qv3vc1ni0jzqhjcdym53cmy-nixos-system-nixos-22.05pre339470.d87b722.drv 
``` 

:(
