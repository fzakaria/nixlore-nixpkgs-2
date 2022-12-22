From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Thu, 22 Dec 2022 11:26:56 +0000
Message-ID: <206707.c1362726463@nixpkgs.nixlore.dev>
In-Reply-To: <206707@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#issuecomment-1362726463
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Keep in mind that if you have already have a working retroarch.cfg, it will point to the previous default location (at $HOME/.config/retroarch/assets), so no assets will be loaded. If you want to change this, just delete the previous config.
> 
> What happens when the assets eventually get garbage collected on my system? Will retroarch(.cfg) be refreshed and use the latest bundled assets?

Fixed with the recent rebase. Now we are unconditionally loading the assets from the default path (that is inside `/nix/store`), even if something is already set there (it is similar to what we already do with core info).

If someone wants to load the assets from somewhere, they can just rebuild the wrapper with `retroarch = retroarchBare.override { withAssets = false; }`, so this shouldn't be a huge loss anyway.
