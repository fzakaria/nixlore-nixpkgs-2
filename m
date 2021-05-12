From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 14:18:03 +0000
Message-ID: <122374.rc631084790@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630626566@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630626566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r631084790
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

After doing it the hard way, I confirmed the easy way: https://github.com/elixir-lang/elixir/blob/78732f428f78f0031ac4e2c6c144f409e4da1d64/lib/mix/lib/mix/tasks/deps.compile.ex#L310

Mix does use ERL_LIBS when compiling. And has for about 6 years: https://github.com/elixir-lang/elixir/commit/c7e9e4f304264c8fc47b799d672a4b0b6fadd7b9

I think we can completely remove the configurePhase.
