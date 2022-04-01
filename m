From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: allow webDomain option
Date: Fri, 01 Apr 2022 09:59:18 +0000
Message-ID: <160916.rc840427257@nixpkgs.nixlore.dev>
In-Reply-To: <160916.patch.289da081d797@nixpkgs.nixlore.dev>
References: <160916@nixpkgs.nixlore.dev> <160916.patch.289da081d797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160916#discussion_r840427257
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -215,6 +216,25 @@ in {
>          type = lib.types.str;
>        };
>  
> +      webDomain = lib.mkOption {
> +        description = ''
> +          You can use this option if you want the Mastodon username domain part to

The [docs](https://docs.joinmastodon.org/admin/config/#web-domain) mention that one should never change this setting for a running server. I think we should reflect that in our documentation of the option.

All in all I'm somewhat hesitant of adding this option. Wouldn't it be better to just allow people to add attributes to `env`? This way people would have to read the official docs and really know what they are doing.
