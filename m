From: "schneebyte" <schneebyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 09 Apr 2021 06:08:49 +0000
Message-ID: <112477.rc610369052@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc609699354@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc609699354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r610369052
X-GitHub-Login: schneebyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,34 +1,49 @@
> [...]
>    '';
>  
>    dontBuild = true;
>  
> -  installPhase = ''
> +  installPhase = attrs.installPhase or ''
> +    runHook preInstall
>      mix deps.get --only ${mixEnv}

Well there is compile time configuration, https://hexdocs.pm/mime/MIME.html for example.
And also the .mix directories in _build/env/lib/xyz/.mix change, but those could be deleted if you pass `--no-deps-check` to next mix command.

I actually got my Elixir project to produce deterministic output, until i added phoenix_live_dashboard to deps, suddenly one .beam file was changing between builds.

I narrowed it down a little. If i compile this a few times the beam file changes.
> defmodule Foo do
>   def bar() do
>     ~r/(?<beginning>((.+?\/){3})).*(?<ending>(\/.*){3})/
>   end
> end
