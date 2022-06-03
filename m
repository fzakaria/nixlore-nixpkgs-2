From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRubyGem: fix bundix cross
Date: Fri, 03 Jun 2022 16:52:28 +0000
Message-ID: <175871.rc889155231@nixpkgs.nixlore.dev>
In-Reply-To: <175871.rc888897401@nixpkgs.nixlore.dev>
References: <175871@nixpkgs.nixlore.dev> <175871.rc888897401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175871#discussion_r889155231
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -87,11 +88,15 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
> [...]
>      ruby makeWrapper
>    ] ++ lib.optionals (type == "git") [ gitMinimal ]
>      ++ lib.optionals (type != "gem") [ bundler ]
> -    ++ lib.optional stdenv.isDarwin darwin.libobjc
> +    ++ nativeBuildInputs;
> +
> +  buildInputs = [
> +    ruby

> shouldn't ruby be in the nativeBuildInputs only?

ruby contains libraries and `addGemPath`,`addRubyLibPath` envHooks which add paths from `buildInputs` to `GEM_PATH` and `RUBYLIB`
