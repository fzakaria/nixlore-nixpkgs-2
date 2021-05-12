From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 03:35:16 +0000
Message-ID: <122374.rc630701127@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630626566@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630626566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630701127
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

I think you're right here, we shouldn't rely on this behavior if it's not documented anywhere.
I've tried to look for reference to the ERL_LIBS in the mix source code but could only find this one
https://github.com/elixir-lang/elixir/blob/78732f428f78f0031ac4e2c6c144f409e4da1d64/lib/mix/lib/mix/tasks/deps.compile.ex#L310
And it doesn't seem that meaningful.
On thee other hand, I couldn't find any mention on the mix behavior with regards to the build directory.
Let me ask on the elixir mailing list so we can try to get a clear answer.
