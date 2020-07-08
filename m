From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Wed, 08 Jul 2020 08:26:17 +0000
Message-ID: <89444.rc451371086@nixpkgs.nixlore.dev>
In-Reply-To: <89444.patch.8774b9090daa@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev> <89444.patch.8774b9090daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#discussion_r451371086
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinnwand.nix b/nixos/modules/services/misc/pinnwand.nix
> @@ -0,0 +1,62 @@
> [...]
> +      type = types.uniq types.attrs;
> +      description = ''
> +        Your <filename>pinnwand.toml</filename> as a Nix attribute set. Look up
> +        possible options in the <link xlink:href="https://github.com/supakeen/pinnwand/blob/master/pinnwand.toml-example">pinnwand.toml-example</link>.
> +      '';
> +      default = {
> +        # https://github.com/supakeen/pinnwand/blob/master/pinnwand.toml-example
> +        database_uri = "sqlite:///var/lib/pinnwand/pinnwand.db";

Does `pinwand` support other database types? Would we be forcing users to store credentials in the nix store under certain scenarios here? Would a separate set of `database` options provide value here?
