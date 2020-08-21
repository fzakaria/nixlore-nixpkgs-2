From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 21 Aug 2020 16:07:59 +0000
Message-ID: <95880.rc474791840@nixpkgs.nixlore.dev>
In-Reply-To: <95880.rc474770083@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev> <95880.rc474770083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#discussion_r474791840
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

OK I [read a bit more in detail](https://www.postgresql.org/docs/11/config-setting.html#CONFIG-SETTING-NAMES-VALUES) and it looks like you can always single quote:
> String: In general, enclose the value in single quotes, doubling any single quotes within the value. Quotes can usually be omitted if the value is a simple number or identifier, however.
