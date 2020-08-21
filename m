From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 21 Aug 2020 22:46:37 +0000
Message-ID: <95880.rc475000347@nixpkgs.nixlore.dev>
In-Reply-To: <95880.patch.2a4426560813@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev> <95880.patch.2a4426560813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#discussion_r475000347
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -212,10 +212,23 @@ in
> [...]
>        };
> 
> -      extraConfig = mkOption {
> -        type = types.lines;
> -        default = "";
> -        description = "Additional text to be appended to <filename>postgresql.conf</filename>.";
> +      settings = mkOption {
> +        type = with types; attrsOf (oneOf [ bool int str ]);

Floating point numbers are also supported here:

> Numeric (integer and floating point): Numeric parameters can be specified in the customary integer and floating-point formats
