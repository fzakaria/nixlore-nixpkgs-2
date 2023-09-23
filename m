From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: specify electron version to match upstream
Date: Sat, 23 Sep 2023 01:54:37 +0000
Message-ID: <254075.c1732177759@nixpkgs.nixlore.dev>
In-Reply-To: <254075@nixpkgs.nixlore.dev>
References: <254075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254075#issuecomment-1732177759
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YellowOnion 

> Also I think in the future I think it's best to have explicit dependency versions like this inside the `./default.nix`

Unfortunately putting custom version overrides into `all-packages.nix` is still fairly necessary and recommended for now, see [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults) for more info. Though of course the goal is to not need this anymore in the future.

> 1. it's impossible to view `all-packages.nix` on github due to it's size.

GitHub actually seems to have improved recently, because that's [now possible](https://github.com/NixOS/nixpkgs/blob/6fbb58f8f501fdec806058bc52d4b71c3c443e2d/pkgs/top-level/all-packages.nix)! Of course, it's still just as messy as before, but I guess we can't use the GitHub argument anymore :)

> 2. `all-packages.nix` will be deprecated in a future version of nixpkgs due to [RFC#0140](https://github.com/NixOS/rfcs/pull/140)

That RFC doesn't deprecate `all-packages.nix`, it merely allows shrinking it down considerably, but not completely. Though yes I do hope future work can completely remove that file :)
