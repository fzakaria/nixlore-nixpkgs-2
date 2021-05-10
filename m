From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Mon, 10 May 2021 04:16:08 +0000
Message-ID: <122374.rc629038406@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629038406
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +    buildPhase = if buildPhase == null
> +    then ''
> +        runHook preBuild
> +        export HEX_OFFLINE=1
> +        export HEX_HOME=`pwd`
> +        export MIX_ENV=prod
> +        export MIX_NO_DEPS=1

this doesn't exist anymore it seems https://hexdocs.pm/mix/Mix.html
