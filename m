From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 4.5.8 -> 4.6.2
Date: Mon, 01 May 2023 08:40:40 +0000
Message-ID: <228951.rc1181464845@nixpkgs.nixlore.dev>
In-Reply-To: <228951.rc1181460357@nixpkgs.nixlore.dev>
References: <228951@nixpkgs.nixlore.dev> <228951.rc1181460357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228951#discussion_r1181464845
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
> @@ -19,55 +17,55 @@ in
> [...]
>        animeConfig = lib.mkOption {
> -        type = json.type;
> -        default = { };
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
>          description = lib.mdDoc ''
> -          The content of /etc/asusd/anime.conf.
> +          The content of /etc/asusd/anime.ront.

Thanks! Can you also add the release note? Somewhere around https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md#backward-incompatibilities-sec-release-2305-incompatibilities
