From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Wed, 04 May 2022 15:36:47 +0000
Message-ID: <170355.rc864986304@nixpkgs.nixlore.dev>
In-Reply-To: <170355.patch.2e65d949908f@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.patch.2e65d949908f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r864986304
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -103,15 +125,11 @@ let
> [...]
> -
> -  noto-fonts-extra = mkNoto {
> -    pname = "noto-fonts-extra";
> -    weights = "{Black,Condensed,Extra,Medium,Semi,Thin}*";
> -  };
> +  noto-fonts = noto-pkg.out;
> +  noto-fonts-extra = noto-pkg.extra;
> +  croscore-fonts = noto-pkg.croscore;

nix-env doesn't differentiate the split outputs. So with this change, `nix-env -iA noto-fonts` would install `noto-fonts-extra` and `croscore-fonts` as well. To avoid this, I think it's preferable to split them into separate derivations instead.
