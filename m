From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Mon, 11 Jan 2021 20:53:47 +0000
Message-ID: <109035.rc555330724@nixpkgs.nixlore.dev>
In-Reply-To: <109035.rc555223718@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.rc555223718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555330724
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -6,17 +6,13 @@ let
> [...]
> -            apcu redis memcached imagick
> -          ];
> -        extraConfig = phpOptionsStr;
> -      };
> +  phpPackage = pkgs.php74.buildEnv {
> +    extensions = { enabled, all }:
> +      enabled
> +      ++ (with all; [ apcu redis memcached imagick ]) # Necessary for vanilla nextcloud

Hmm. Good question. Maybe not. With the new change, we could definitely make these extensions dependent on the options, and it's a good idea if it works.

It seems that the memcached option is actually never used for anything. Is that right?
