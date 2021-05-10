From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Mon, 10 May 2021 23:41:26 +0000
Message-ID: <122374.rc629750526@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc629750404@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc629750404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629750526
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

My thinking is that, since this was added with a typo, it probably doesn't work anymore and is a relic from some times yonder.
