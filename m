From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Sun, 21 Nov 2021 19:03:09 +0000
Message-ID: <138368.rc753840849@nixpkgs.nixlore.dev>
In-Reply-To: <138368.rc753743202@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev> <138368.rc753743202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#discussion_r753840849
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -59,6 +48,13 @@ let
> [...]
>        , makeWrapper, buildRubyGem, defaultGemConfig
> +      , baseRuby ? if stdenv.hostPlatform != stdenv.buildPlatform
> +        then buildPackages.ruby
> +        else if useRailsExpress then self.override {
> +          useRailsExpress = false;
> +          docSupport = false;
> +          rubygemsSupport = false;
> +        } else null

I like the unconditional use of `buildPackages.ruby` here, thanks!

@SuperSandro2000 done!
