From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Wed, 23 Nov 2022 08:52:20 +0000
Message-ID: <117126.rc1030167025@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc872349615@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc872349615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1030167025
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -330,7 +337,7 @@ in {
>  
>          passwordFile = lib.mkOption {
>            type = lib.types.nullOr lib.types.path;
> -          default = "/var/lib/mastodon/secrets/db-password";
> +          default = null;

But people who have had a working setup before will have a broken one now without a simple means to fix it. They will not know what the previous location was and suddenly need to set it, it seems to me?
