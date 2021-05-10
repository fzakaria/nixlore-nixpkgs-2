From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Mon, 10 May 2021 04:18:59 +0000
Message-ID: <122374.rc629038968@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629038968
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,93 @@
> [...]
> +    else buildPhase;
> +
> +    installPhase = if installPhase == null
> +    then ''
> +        runHook preInstall
> +        MIXENV=prod
> +        if [ -d "_build/shared" ]; then
> +          MIXENV=shared

We have to check what this MIXENV thing is used for.
I would tend to remove it., especially since its `MIX_ENV` and not `MIXENV`.
I wonder how we can find out what it was used for.
(the whole blok of the `if ...`
