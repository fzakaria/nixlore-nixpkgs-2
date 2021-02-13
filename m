From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Feb 2021 01:43:44 +0000
Message-ID: <112477.rc575600859@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc575231147@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc575231147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r575600859
X-GitHub-Login: happysalada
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

Can you detail a bit what you mean?
I have no problem with changing this, just want to understand where the issue lies.
I was actually thinking of setting the deps_path to where dependencies are already and not even do a copy.
