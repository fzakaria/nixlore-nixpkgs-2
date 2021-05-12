From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 05:20:59 +0000
Message-ID: <122374.rc630731730@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630622203@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630622203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630731730
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,89 @@
> [...]
> +    inherit src;
> +
> +    MIX_ENV = mixEnv;
> +    MIX_DEBUG = if enableDebugInfo then 1 else 0;
> +    HEX_OFFLINE = 1;
> +
> +    setupHook = attrs.setupHook or
> +      writeText "setupHook.sh" ''

One more thought here. (the ERL_LIBS thing needs to be clarified, but leaving that aside)

instead of parsing the ERL_LIBS again in the configurePhase, how about populating the _build directory here directly ?
something like
```
      mkdir -p _build/$MIX_ENV/lib
      lib_path="$1/lib/erlang/lib"
      addToSearchPath ERL_LIBS "$lib_path"
      for dir in $(ls $lib_path) ; do
        dest=$(echo "$dir" | cut -d '-' -f1)
        # some dependencies could have populated the path
        # makeup_elixir depends on makeup and nimble_parsec, makeup also depends on nimble_parsec
        if ! test -d _build/$MIX_ENV/lib/$dest ; then
          [[ $MIX_DEBUG -eq 1 ]] && echo "Linking $lib_path/$dir to _build/$MIX_ENV/lib/$dest"
          ln -s $lib_path/$dir _build/$MIX_ENV/lib/$dest
        fi
      done
```

Just a thought, this adds an if condition but saves the `while read` part
