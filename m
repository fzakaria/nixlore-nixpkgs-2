From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Sun, 16 Jan 2022 20:20:50 +0000
Message-ID: <155257.rc785489875@nixpkgs.nixlore.dev>
In-Reply-To: <155257@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r785489875
X-GitHub-Login: IvarWithoutBones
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

I'm not quite sure what the best place to set this is, all hooks depend on it. Maybe a seperate hook that doesn't run in any specific phase, but just exports the variable?
