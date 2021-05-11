From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 03:20:15 +0000
Message-ID: <122374.rc629818598@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc629750404@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc629750404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629818598
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,81 @@
> [...]
> +      export MIX_HOME="$TEMPDIR/mix"
> +      mix compile --no-deps-check
> +      runHook postBuild
> +    '';
> +
> +    installPhase = attrs.installPhase or ''
> +      runHook preInstall
> +      if [ -d "_build/shared" ]; then

The only reason this if statement exists is to check if `mix compile` placed artifacts in "_build/shared" instead of "_build/$MIX_ENV". I don't think that should ever happen, so I'm inclined to agree that it can be removed. I want to test building a few packages first, though. Chesterton's Fence and what not.
