From: "kylehendricks" <kylehendricks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: moved to linux-kernels.nix
Date: Wed, 14 Jun 2023 00:38:18 +0000
Message-ID: <232136.c1590254969@nixpkgs.nixlore.dev>
In-Reply-To: <232136@nixpkgs.nixlore.dev>
References: <232136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232136#issuecomment-1590254969
X-GitHub-Login: kylehendricks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this being unmerged be the reason that the gasket/apex modules aren't loading? I'm using the default kernel and have this in my config:
> 
> ```nix
>   environment.systemPackages = with pkgs; [
>     gasket
>   ];
> ```
> 
> Is there a workaround that I can add to my config to load the modules until this is merged? Thanks!

I'm a nix noob so I'm certain there is a cleaner way to do this but this is the first thing I got that worked:
```
  boot.extraModulePackages = [
      (config.boot.kernelPackages.callPackage (builtins.fetchurl {
          url = "https://github.com/NixOS/nixpkgs/raw/eb0f101b8aa0b704e103164699350fd3914c298c/pkgs/os-specific/linux/gasket/default.nix";
          sha256 = "0hi6cnb36qqwnspb2r94pkw99zn7b22b7hxl70c6iwb0hcg7j0bz";
          }) {})
  ];
  ```
