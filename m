From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Fri, 25 Nov 2022 08:25:43 +0000
Message-ID: <198130.rc1032114158@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1032062828@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1032062828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1032114158
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -587,27 +601,166 @@ in {
> [...]
>          forceSSL = true; # mastodon only supports https
>          enableACME = true;
>  
> -        locations."/system/".alias = "/var/lib/mastodon/public-system/";
> -
>          locations."/" = {
>            tryFiles = "$uri @proxy";
> +          priority = 1100;

I see. Looks like the default value is 1000, maybe it'd be sufficient to set all the mastodon locations to the same non-1000 priority value so they get grouped together and not mixed with other definitions. Having to manually maintain the ordering here seems tedious. But I'm new to contributing here, so if it's idiomatic, go for it.
