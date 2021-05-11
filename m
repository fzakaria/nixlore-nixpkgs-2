From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 05:43:15 +0000
Message-ID: <122374.rc629861026@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc629750404@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc629750404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629861026
X-GitHub-Login: happysalada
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

regarding this, after lots of testing. This happens for the dependency db_connection
