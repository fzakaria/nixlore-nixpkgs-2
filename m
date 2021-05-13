From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Thu, 13 May 2021 03:00:28 +0000
Message-ID: <122374.rc631530332@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630622203@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630622203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r631530332
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,89 @@
> [...]
> +    inherit src;
> +
> +    MIX_ENV = mixEnv;
> +    MIX_DEBUG = if enableDebugInfo then 1 else 0;
> +    HEX_OFFLINE = 1;
> +
> +    setupHook = attrs.setupHook or
> +      writeText "setupHook.sh" ''

Thanks for the clarification!
