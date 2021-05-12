From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: support user and group options
Date: Wed, 12 May 2021 02:19:36 +0000
Message-ID: <122647.rc630677942@nixpkgs.nixlore.dev>
In-Reply-To: <122647.patch.fff9cf00fd1c@nixpkgs.nixlore.dev>
References: <122647@nixpkgs.nixlore.dev> <122647.patch.fff9cf00fd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122647#discussion_r630677942
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -142,13 +154,13 @@ in {
>        };
>      };
>  
> -    users.users.caddy = {
> -      group = "caddy";
> -      uid = config.ids.uids.caddy;
> +    users.users.${cfg.user} = {

Since you're looking for maximum flexibility I would suggest using the regular pattern in our module system of conditionally provisioning the user and group, only if the default values are provided.
