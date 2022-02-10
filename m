From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Thu, 10 Feb 2022 20:00:34 +0000
Message-ID: <155257.rc804059856@nixpkgs.nixlore.dev>
In-Reply-To: <155257.rc794987178@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev> <155257.rc794987178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r804059856
X-GitHub-Login: IvarWithoutBones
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

Good catch, ill fix that to be dependant on `version` existing. There is a few cases where `pname` is used in `build-dotnet-module/default.nix` as well, for simplicities sake ive used `name` as a fallback. Derivations can now just set `name` :)
