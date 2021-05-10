From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Mon, 10 May 2021 04:17:27 +0000
Message-ID: <122374.rc629038660@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629038660
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,93 @@
> [...]
> +    buildPhase = if buildPhase == null
> +    then ''
> +        runHook preBuild
> +        export HEX_OFFLINE=1
> +        export HEX_HOME=`pwd`
> +        export MIX_ENV=prod
> +        export MIX_NO_DEPS=1
> +        mix compile ${debugInfoFlag} --no-deps-check

the debugInfoFlag is wrong here. It should be a global MIX_DEBUG
see mix-release for how to do it if you want more info.
Let me know of course if you want clarification
