From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Wed, 04 May 2022 19:48:18 +0000
Message-ID: <170355.rc865254311@nixpkgs.nixlore.dev>
In-Reply-To: <170355.rc864986304@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.rc864986304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r865254311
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

I think fonts installed by nix-env would be picked up by fontconfig on NixOS systems. The default configuration in the fontconfig package includes the Nix user profile and default profile in its search path.

https://github.com/NixOS/nixpkgs/blob/b4cc9cd38f05f1a764e21bfb1b14e89be76068b0/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl#L38-L48
