From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 00:25:59 +0000
Message-ID: <122374.rc630626566@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630626566
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    buildInputs = buildInputs ++ [ elixir hex ];
> +    propagatedBuildInputs = propagatedBuildInputs ++ beamDeps;
> +
> +    configurePhase = attrs.configurePhase or ''
> +      runHook preConfigure
> +
> +      mkdir -p _build/$MIX_ENV/lib

I really like what you did in this block. I did something a little too complicated, this is much simpler.

I gave it some thought and I'm trying to figure out if there isn't a simpler way.

If mix finds dependencies with $ERL_LIBS then do we even need to make a symlink to the _build directory? The setup hook should have taken care of adding dependencies for us.

I tested removing everything in between preConfigure and postConfigure and it looks like it works. everything compiles.

Maybe I'm missing something though.
