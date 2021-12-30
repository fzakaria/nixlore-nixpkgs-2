From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Better description, user and group handling
Date: Thu, 30 Dec 2021 10:31:52 +0000
Message-ID: <150846.rc776666174@nixpkgs.nixlore.dev>
In-Reply-To: <150846.rc776314913@nixpkgs.nixlore.dev>
References: <150846@nixpkgs.nixlore.dev> <150846.rc776314913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150846#discussion_r776666174
X-GitHub-Login: onny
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

Oh okay, good to know!
