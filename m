From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Mar 2021 14:06:23 +0000
Message-ID: <112477.rc592387310@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc590398333@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc590398333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r592387310
X-GitHub-Login: minijackson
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

It is possible to have some Elixir apps that have no dependencies, to me it would feel weird to ask for a `fetchMixDeps` of no deps. I would personnaly go for something like this:

```nix
''
${optionalString (mixDeps != null)
  "cp ... ${mixDeps} ..."}"
''
```
