From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Mon, 10 May 2021 04:20:01 +0000
Message-ID: <122374.rc629039182@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629039182
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ''
> +    else configurePhase ;
> +
> +
> +    buildPhase = if buildPhase == null
> +    then ''
> +        runHook preBuild
> +        export HEX_OFFLINE=1

I would leave the env vars as an attribute and only the ones that are dynamic in the buildPhase.
So inn this case only HEX_HOME would stay here IMO.
