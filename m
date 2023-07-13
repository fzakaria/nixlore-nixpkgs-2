From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Thu, 13 Jul 2023 13:58:36 +0000
Message-ID: <243050.rc1262604966@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261058926@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261058926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1262604966
X-GitHub-Login: Izorkin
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

I don't remember encountering this error.
Wouldn't this make the configuration more complicated? The current variant is used in gitea/forgejo too.
