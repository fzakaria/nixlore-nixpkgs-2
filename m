From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Mon, 10 May 2021 23:41:05 +0000
Message-ID: <122374.rc629750404@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629750404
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

I looked for this shared thing, but still can't find anything on it.
How do you feel about removing it?
No worries if you disagree.
