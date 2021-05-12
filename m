From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 01:58:49 +0000
Message-ID: <122374.rc630664836@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630626566@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630626566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630664836
X-GitHub-Login: ydlr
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

My understanding is the compiled modules use $ERL_LIBS to find imports at runtime, but mix does not. Mix expects everything to be in the _build directory.

Maybe everything worked without the configurePhase because the dependencies weren't actually required to build the project. You still want to list them so they will be installed and added to ERL_LIBS, which will be needed at runtime.
