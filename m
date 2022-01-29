From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Sat, 29 Jan 2022 02:35:47 +0000
Message-ID: <155257.rc794987016@nixpkgs.nixlore.dev>
In-Reply-To: <155257.rc785489875@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev> <155257.rc785489875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r794987016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/build-dotnet-module/hooks/dotnet-configure-hook.sh
> @@ -0,0 +1,32 @@
> [...]
> +
> +    runHook preConfigure
> +
> +    if [ -z "${enableParallelBuilding-}" ]; then
> +        parallelFlag="--disable-parallel"
> +    fi
> +
> +    export HOME=$(mktemp -d)

I would just export it at the earliest possible point we need it. We don't need to create a giant mess of hooks.
