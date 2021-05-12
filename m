From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 14:15:01 +0000
Message-ID: <122374.rc631081992@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630626566@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630626566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r631081992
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

It appears that mix does use ERL_LIBS at compile time. Here is what I've found from trial and error:

* Running `mix compile --no-deps-check` in an environment without the dependencies in ERL_LIBS fails with an error.
* Running `mix compile --no-deps-check` in an environment with the dependencies in ERL_LIBS will compile.
* Running `mix compile` without `--no-deps-check` will always fail if dependencies are not in _build/$MIX_ENV/lib
