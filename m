From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Fri, 20 May 2022 07:07:37 +0000
Message-ID: <119049.rc877811196@nixpkgs.nixlore.dev>
In-Reply-To: <119049.rc816085911@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.rc816085911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r877811196
X-GitHub-Login: minijackson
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

@erictapen from a quick look at the [implementation](https://github.com/elixir-lang/elixir/blob/v1.13.4/lib/elixir/lib/config.ex#L123-L165=), it seems like `config :logger, level: :debug` should be equivalent to `config :logger, :level, :debug`. So you should be able to get what you want using this:

```nix
{ ":logger".":level" = (pkgs.formats.elixirConf { }).lib.mkAtom ":debug"; }
```

I was worried for a second that there might be cases where the second argument to `config/2` is not a keyword list, but it seems like it is [always the case](https://github.com/elixir-lang/elixir/blob/v1.13.4/lib/elixir/lib/config.ex#L125). Although I agree this might not be intuitive for end users not familiar with Elixir. I'm not sure what we should do about this, though, maybe a mention of this case in the documentation?
