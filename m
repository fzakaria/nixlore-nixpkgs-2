From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 23:52:43 +0000
Message-ID: <122374.rc630612090@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630611976@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630611976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630612090
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    installPhase = attrs.installPhase or ''
> +      runHook preInstall
> +      if [ -d "_build/shared" ]; then
> +        MIX_ENV=shared
> +      fi
> +      mkdir -p "$out/lib/erlang/lib/${name}-${version}"
> +      for reldir in src ebin priv include; do

I'm not sure what the `success=1` is about though
