From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Sun, 21 Nov 2021 03:50:43 +0000
Message-ID: <138368.rc753743085@nixpkgs.nixlore.dev>
In-Reply-To: <138368.rc744289922@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev> <138368.rc744289922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#discussion_r753743085
X-GitHub-Login: r-burns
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

IIUC, the pattern Sandro prefers here is to always define baseRuby, and then have a separate bool-typed parameter (maybe useBaseRuby) that determines whether it should be used. I'll try to demonstrate with an inline suggestion, if that makes more sense.
