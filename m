From: "toh995" <toh995@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Sat, 09 Sep 2023 17:01:37 +0000
Message-ID: <252769.c1712555243@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1712555243
X-GitHub-Login: toh995
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The simplist way to fix this is to set `qtile.package` to the `nixpkgs/nixos-23.05` version of `qtile`.
> 
> If you're using flakes you can [add multiple `nixpkgs` channels](https://nixos.wiki/wiki/Flakes#Importing_packages_from_multiple_channels) and do something like:
> 
> ```nix
> {
>   services.xserver.windowManager.qtile = {
>     enable = true;
>     package = pkgs.stable.qtile;
>   };
> }
> ```
> 
> Or use whatever method you prefer to get `nixpkgs/nixos-23.05`.

This didn't work for me. But I got it working by downgrading my entire config to stable 23.05. :shrug:
