From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Sun, 23 Jul 2023 20:47:11 +0000
Message-ID: <243050.rc1271556103@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261058926@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261058926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1271556103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +        };
> +
> +        locations."= /favicon.ico" = {
> +          alias = "${cfg.package.static-compressed}/favicon.ico";
> +        };
> +
> +        locations."^~ /static/" = {
> +          alias = "${cfg.package.static-compressed}/";

It is not an error but you're machine rather needs to compress the files yourself which can take a bit.

> The current variant is used in gitea/forgejo too.

They don't require compressed files all the time, you need to overwrite the package to use it.
