From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Sat, 29 Jan 2022 02:37:34 +0000
Message-ID: <155257.rc794987178@nixpkgs.nixlore.dev>
In-Reply-To: <155257@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r794987178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/hooks/dotnet-build-hook.sh b/pkgs/build-support/build-dotnet-module/hooks/dotnet-build-hook.sh
> @@ -0,0 +1,37 @@
> [...]
> +    for project in ${projectFile[@]} ${testProjectFile[@]}; do
> +        env \
> +            dotnet build "$project" \
> +                -maxcpucount:$maxCpuFlag \
> +                -p:BuildInParallel=$parallelBuildFlag \
> +                -p:ContinuousIntegrationBuild=true \
> +                -p:Deterministic=true \
> +                -p:Version="${version}" \

What happens if just name is set and version is left empty?
