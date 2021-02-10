From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Wed, 10 Feb 2021 12:07:27 +0000
Message-ID: <112477.rc573675609@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc573560378@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc573560378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r573675609
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,69 @@
> [...]
> +      postUnpack = ''
> +        export HEX_HOME="$TMPDIR/hex"
> +        export MIX_HOME="$TMPDIR/mix"
> +        export MIX_DEPS_PATH="$TMPDIR/deps"
>  
> +        # Rebar
> +        mix local.rebar rebar "${rebar}/bin/rebar"
> +        mix local.rebar rebar3 "${rebar3}/bin/rebar3"

For reference, it is the case, here is the code
 https://github.com/elixir-lang/elixir/blob/v1.11.3/lib/mix/lib/mix/tasks/local.rebar.ex#L68
