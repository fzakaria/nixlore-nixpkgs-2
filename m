From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Tue, 21 Mar 2023 13:09:54 +0000
Message-ID: <203621.rc1143348523@nixpkgs.nixlore.dev>
In-Reply-To: <203621.patch.05885a166b4e@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev> <203621.patch.05885a166b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#discussion_r1143348523
X-GitHub-Login: erictapen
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

I know of your usecase, but still I think it's unintuitive to create the user only if it is called `gollum`. That is logic that the user can't know about unless they look into the module.

How about we always create the user, but set stuff like `createHome` and `isSystemUser` with `mkDefault`? This way you remaining config easily overrides it.
