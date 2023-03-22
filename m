From: "jooooscha" <jooooscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Wed, 22 Mar 2023 10:23:58 +0000
Message-ID: <203621.rc1144562307@nixpkgs.nixlore.dev>
In-Reply-To: <203621.rc1143348523@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev> <203621.rc1143348523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#discussion_r1144562307
X-GitHub-Login: jooooscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -91,18 +91,30 @@ in
> [...]
> +    };
>    };
>  
>    config = mkIf cfg.enable {
>  
> -    users.users.gollum = {
> -      group = config.users.users.gollum.name;
> +    users.users.gollum = mkIf (cfg.user == "gollum") {

I wanted to always create a user, originally, but @RaitoBezarius said I should change it.

This is my first PR for nix packages, I don't know your coding style or preferred defaults. Therefore, I just followed his suggestion.

However, I think your idea is much better. I will change it back, as soon as I have time.
