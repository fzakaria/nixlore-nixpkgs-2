From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Sat, 29 Jan 2022 02:38:09 +0000
Message-ID: <155257.rc794987223@nixpkgs.nixlore.dev>
In-Reply-To: <155257@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r794987223
X-GitHub-Login: SuperSandro2000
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

Do we local those variables in other hooks?
