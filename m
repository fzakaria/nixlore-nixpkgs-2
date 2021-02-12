From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Feb 2021 13:43:01 +0000
Message-ID: <112477.rc575231147@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r575231147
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

Is there any particular reason to put mix deps in the directory, and not directly in `$src/deps`? I personally find that this makes the environment a bit different than usual, which can surprise users. At least it bite me a little bit while I was fixing the Mobilizon build, although this was definitely not a major issue.
