From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 21 Aug 2020 15:39:46 +0000
Message-ID: <95880.rc474776989@nixpkgs.nixlore.dev>
In-Reply-To: <95880.rc474770083@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev> <95880.rc474770083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#discussion_r474776989
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -212,10 +211,20 @@ in
> [...]
> +        type = with types; attrsOf (oneOf [ bool int str ]);
> +        default = {};
> +        description = ''
> +        '';
> +        example = literalExample ''
> +          {
> +            log_connections = true;
> +            log_statement = "'all'";

I *briefly* looked through the configuration format and I was left with the impression some values needed and others did not. If someone more familiar with `postgresql` can confirm whether we can unconditionally add single quotes to all `str` values we could make that change.
