From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Sun, 07 Nov 2021 17:23:17 +0000
Message-ID: <138368.rc744289922@nixpkgs.nixlore.dev>
In-Reply-To: <138368.patch.4ac0f8e045b3@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev> <138368.patch.4ac0f8e045b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#discussion_r744289922
X-GitHub-Login: SuperSandro2000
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

It would be nice if we wouldn't null this.
