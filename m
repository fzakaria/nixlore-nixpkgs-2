From: "paramoNNNN" <paramoNNNN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cerebro launcher
Date: Sat, 28 Jun 2025 13:50:33 +0000
Message-ID: <214977.c3015287120@nixpkgs.nixlore.dev>
In-Reply-To: <214977@nixpkgs.nixlore.dev>
References: <214977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214977#issuecomment-3015287120
X-GitHub-Login: paramoNNNN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Creator54](https://github.com/Creator54) thank you for the snippet.
> 
> For those of us who are Nix-challenged (me), here's my module based on the above snippet that I import with `configuration.nix`:
> 
> ```
> { config, pkgs, ... }:
> 
> let
>   version = "0.11.0";
>   cerebro = pkgs.appimageTools.wrapType2 {
>     name = "Cerebro";
>     src = pkgs.fetchurl {
>       url = "https://github.com/cerebroapp/cerebro/releases/download/v${version}/Cerebro-${version}.AppImage";
>       sha256 = "sha256-+rjAMoQI3KTmHGFnyFoe20qIrAEi0DL3ksInFy677P8=";
>     };
>   };
> in {
>   environment.systemPackages = [ cerebro ];
> }
> ```

For anyone come into this, I had to add `version` and `pname` after `name = "Cerebro"` to make it to work.
