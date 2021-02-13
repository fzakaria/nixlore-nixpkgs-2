From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Feb 2021 11:52:13 +0000
Message-ID: <112477.rc575658327@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc575231147@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc575231147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r575658327
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,71 @@
> [...]
> -      ${erlang}/bin/escript ${bootstrapper}
> -      runHook postConfigure
> -    ''
> -    else configurePhase ;
> +      postUnpack = ''
> +        export HEX_HOME="$TMPDIR/hex"
> +        export MIX_HOME="$TMPDIR/mix"
> +        export MIX_DEPS_PATH="$TMPDIR/deps"

> Can you detail a bit what you mean?

When packaging mobilizon, I had to provide some locale files in a dependency directory, because it was downloading them at build time. My first instinct was to add this in pre-build:

```bash
cp -R ${cldrLocales}/* deps/ex_cldr/priv/cldr/locales/
```

That was because in a "normal" elixir project, the dependencies are under the same directory as the source code. But with the current implementation, this had to be corrected to:

```bash
cp -R ${cldrLocales}/* $MIX_DEPS_PATH/ex_cldr/priv/cldr/locales/
```

> So regarding this, doing a cp on $src will not work

What about if you do `cp --no-preserve=mode -R "${mixDeps}" ./deps`? I think the `$src` is the nix store path of the source, not the current build directory, my bad.

This really is just nitpicking, though, if it's a hassle, you can just forget about it ^^
