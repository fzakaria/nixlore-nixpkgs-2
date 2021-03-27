From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add config option for disabling analytics
Date: Sat, 27 Mar 2021 16:23:59 +0000
Message-ID: <97361.rc602738531@nixpkgs.nixlore.dev>
In-Reply-To: <97361.patch.28ed298dcdaf@nixpkgs.nixlore.dev>
References: <97361@nixpkgs.nixlore.dev> <97361.patch.28ed298dcdaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97361#discussion_r602738531
X-GitHub-Login: sternenseemann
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

I think we should default to `false` regardless of what upstream's default behavior is.

This tracking may be anonymous to Netdata Inc., but Google Analytics (or whatever service they'll use) still needs to collect user related data which may even be a legal issue in the EU.

IMO we shouldn't have services in nixpkgs which track users for the benefit of some third party.
