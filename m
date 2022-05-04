From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Wed, 04 May 2022 17:38:12 +0000
Message-ID: <170355.rc865104775@nixpkgs.nixlore.dev>
In-Reply-To: <170355.rc864986304@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.rc864986304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r865104775
X-GitHub-Login: Mathnerd314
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

And outputsToInstall is `[ "out" ]` so only the base noto fonts will be installed, the hacks will only be needed for croscore and extra.
