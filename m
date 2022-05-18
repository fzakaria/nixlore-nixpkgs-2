From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Wed, 18 May 2022 22:07:04 +0000
Message-ID: <119049.rc876420329@nixpkgs.nixlore.dev>
In-Reply-To: <119049.rc816085911@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.rc816085911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r876420329
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -147,4 +156,202 @@ rec {
> [...]
> +            str
> +            (attrsOf valueType)
> +            (listOf valueType)
> +          ]) // {
> +          description = "Elixir value";
> +        };
> +      in
> +      attrsOf (attrsOf (valueType));

@minijackson I'm stumbling over a case where I think this isn't the case. I want to generate this config:

```exs
import Config

config :logger, level: :debug
```

My current code is `(formats.elixirConf { }).generate "test" { ":logger".level = (pkgs.formats.elixirConf { }).lib.mkAtom ":debug"; }`, which results in

```exs
import Config

config :logger, level, :debug
```

(Note the missing colon after `level`.)

I have absolutely no clue about elixir, but it looks to me like there are two implementations of the `config` function. One that takes three arguments and this one: https://hexdocs.pm/elixir/Config.html#config/2

Any idea how I could achieve my goal using the existing implementation? Or what would need to be changed?
