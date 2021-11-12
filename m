From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Fri, 12 Nov 2021 22:17:21 +0000
Message-ID: <138368.rc748616379@nixpkgs.nixlore.dev>
In-Reply-To: <138368.rc744289922@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev> <138368.rc744289922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#discussion_r748616379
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

what would you like as an alternative? a build can be performed with or without a `baseRuby`, it just felt naturally nullable to me.
