From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Wed, 10 Mar 2021 00:41:49 +0000
Message-ID: <112477.rc590870931@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc590398333@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc590398333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r590870931
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,90 @@
> [...]
> -    else setupHook;
> +    # Rebar
> +    export REBAR_GLOBAL_CONFIG_DIR="$TEMPDIR/rebar3"
> +    export REBAR_CACHE_DIR="$TEMPDIR/rebar3.cache"
>  
> -    inherit buildInputs;
> -    propagatedBuildInputs = [ hex elixir ] ++ beamDeps;
> +    cp --no-preserve=mode -R "${mixDeps}" "$MIX_DEPS_PATH"

I guess the param should be made mandatory then?
I can't think of a case where you would not pass mixDeps.
What do you think?
