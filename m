From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Mon, 23 May 2022 09:44:28 +0000
Message-ID: <173671.rc879243042@nixpkgs.nixlore.dev>
In-Reply-To: <173671.patch.941458e0b950@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev> <173671.patch.941458e0b950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#discussion_r879243042
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
> @@ -29,6 +29,8 @@ let
>      meta = common.meta // {
>        maintainers = with lib.maintainers;
>        common.meta.maintainers ++ [ rardiol ];
> +      # /nix/store/s8xaq3x7mcysvd752in2nihb1nr6svsl-SDL2-2.0.20-dev/include/SDL2/SDL_events.h:645:65: error: use of old-style cast [-Werror,-Wold-style-cast]
> +      broken = (stdenv.isDarwin && stdenv.isx86_64);

No `stdenv` in inputs
