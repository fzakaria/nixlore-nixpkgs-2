From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add config option for disabling analytics
Date: Sat, 27 Mar 2021 16:40:08 +0000
Message-ID: <97361.rc602743869@nixpkgs.nixlore.dev>
In-Reply-To: <97361.rc602738531@nixpkgs.nixlore.dev>
References: <97361@nixpkgs.nixlore.dev> <97361.rc602738531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97361#discussion_r602743869
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -122,9 +122,20 @@ in {
> [...]
>            };
>          '';
> -        };
> +      };
> +
> +      enableAnalyticsReporting = mkOption {
> +        type = types.bool;
> +        default = true;

I'd tend to agree, but I didn't really want to introduce an opinionated choice like that in absence of existing policy (unless that exists and I missed it).

People in the #nixos IRC channel also seemed to be of the opinion it should default to false, too, so I'll change it unless there's some objection.
