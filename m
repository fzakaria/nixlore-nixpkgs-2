From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Sun, 21 Nov 2021 03:52:52 +0000
Message-ID: <138368.rc753743202@nixpkgs.nixlore.dev>
In-Reply-To: <138368.patch.4ac0f8e045b3@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev> <138368.patch.4ac0f8e045b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#discussion_r753743202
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

```suggestion
      , baseRuby ? buildPackages.ruby.override {
          useRailsExpress = false;
          docSupport = false;
          rubygemsSupport = false;
        }
      , useBaseRuby ? stdenv.buildPlatform != stdenv.hostPlatform || useRailsExpress
```

and then useBaseRuby as the condition below instead of (baseRuby != null)
