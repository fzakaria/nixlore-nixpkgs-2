From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 22 Mar 2021 00:28:43 +0000
Message-ID: <112477.rc598364693@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r598364693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,93 @@
> [...]
> +    # Rebar
> +    export REBAR_GLOBAL_CONFIG_DIR="$TEMPDIR/rebar3"
> +    export REBAR_CACHE_DIR="$TEMPDIR/rebar3.cache"
> +
> +    ${lib.optionalString (mixDeps != null)
> +      ''
> +      cp --no-preserve=mode -R "${mixDeps}" "$MIX_DEPS_PATH"
> +      ''

```suggestion
    ${lib.optionalString (mixDeps != null) ''
      cp --no-preserve=mode -R "${mixDeps}" "$MIX_DEPS_PATH"
    ''
```
