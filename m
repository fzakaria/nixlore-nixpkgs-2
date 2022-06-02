From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRubyGem: fix bundix cross
Date: Thu, 02 Jun 2022 10:09:51 +0000
Message-ID: <175871.rc887791417@nixpkgs.nixlore.dev>
In-Reply-To: <175871.patch.6b8ce2acdf84@nixpkgs.nixlore.dev>
References: <175871@nixpkgs.nixlore.dev> <175871.patch.6b8ce2acdf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175871#discussion_r887791417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -87,11 +88,15 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
> [...]
>    ] ++ lib.optionals (type == "git") [ gitMinimal ]
>      ++ lib.optionals (type != "gem") [ bundler ]
> -    ++ lib.optional stdenv.isDarwin darwin.libobjc
> +    ++ nativeBuildInputs;
> +
> +  buildInputs = [
> +    ruby
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.libobjc ]

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [ libobjc ]
```
darwin is to be treated as pkgs.
