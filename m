From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Thu, 10 Feb 2022 20:00:39 +0000
Message-ID: <155257.rc804059916@nixpkgs.nixlore.dev>
In-Reply-To: <155257.rc794987223@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev> <155257.rc794987223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r804059916
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/hooks/dotnet-build-hook.sh b/pkgs/build-support/build-dotnet-module/hooks/dotnet-build-hook.sh
> @@ -0,0 +1,37 @@
> [...]
> +dotnetBuildHook() {
> +    echo "Executing dotnetBuildHook"
> +
> +    runHook preBuild
> +
> +    if [ ! -z "${enableParallelBuilding-}" ]; then
> +        maxCpuFlag="$NIX_BUILD_CORES"
> +        parallelBuildFlag="true"

`$maxCpuFlag` is used in `dotnet-check-hook`, and the value stays the same. The second one only seems to be used while actually building.
