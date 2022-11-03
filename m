From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Thu, 03 Nov 2022 11:29:09 +0000
Message-ID: <199040.rc1012780759@nixpkgs.nixlore.dev>
In-Reply-To: <199040.rc1010929841@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.rc1010929841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1012780759
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -425,6 +425,14 @@ in {
>            Do automatic database migrations.
>          '';
>        };
> +
> +      mediaAutoRemove = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

Actually I'd like to have more configurability here. How about 

```
services.mastodon.mediaAutoRemove.enable
services.mastodon.mediaAutoRemove.startAt (default "daily")
services.mastodon.mediaAutoRemove.olderThanDays (default 30)
```
?

This way users could choose the interval themselves according to their usecase.
