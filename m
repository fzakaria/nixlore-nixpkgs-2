From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Better description, user and group handling
Date: Wed, 29 Dec 2021 13:01:23 +0000
Message-ID: <150846.rc776314913@nixpkgs.nixlore.dev>
In-Reply-To: <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
References: <150846@nixpkgs.nixlore.dev> <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150846#discussion_r776314913
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -220,20 +251,16 @@ in {
> [...]
>      };
>  
> -    users.users = optionalAttrs (cfg.user == "maddy") {
> -      maddy = {
> -        description = "Maddy service user";
> +    users.users = optionalAttrs (cfg.user == name) {
> +      ${name} = {
> +        inherit uid;

We have an explicit policy against using `uids` unless actually needed: https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md

Please use `isSystemUser` instead.
