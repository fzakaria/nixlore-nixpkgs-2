From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix default pager environment
Date: Tue, 07 Sep 2021 00:41:48 +0000
Message-ID: <128916.rc703106666@nixpkgs.nixlore.dev>
In-Reply-To: <128916.rc663989291@nixpkgs.nixlore.dev>
References: <128916@nixpkgs.nixlore.dev> <128916.rc663989291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128916#discussion_r703106666
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -18,7 +18,8 @@ in
>  
>      environment.variables =
>        { NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
> -        PAGER = mkDefault "less -R";
> +        PAGER = mkDefault "less";
> +        LESS = mkDefault "-R";

Especially with git. From the previous PR:

https://github.com/NixOS/nixpkgs/pull/13470#issuecomment-189076451

> I think this will regress e.g. git - it normally sets LESS=-FRSX but not anymore since it's already set in the environment.
