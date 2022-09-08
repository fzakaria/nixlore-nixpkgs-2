From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 03:29:28 +0000
Message-ID: <190129.rc965468484@nixpkgs.nixlore.dev>
In-Reply-To: <190129.r1100018010@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.r1100018010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965468484
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/0001-make-tarball-deterministic.patch b/pkgs/development/compilers/dotnet/sdk/0001-make-tarball-deterministic.patch
> @@ -0,0 +1,57 @@
> [...]
> +--- a/src/SourceBuild/Arcade/tools/SourceBuildArcadeTarball.targets
> ++++ b/src/SourceBuild/Arcade/tools/SourceBuildArcadeTarball.targets
> +@@ -177,7 +177,7 @@
> +       WorkingDirectory="$(TarballRepoSourceDir)" />
> +
> +     <Exec
> +-      Command="git submodule foreach 'rm -rf %24%28git rev-parse --git-dir%29/objects ||:'"
> ++      Command="git submodule foreach 'cd %24%28git rev-parse --git-dir%29 %26%26 rm -rf objects/* logs index hooks packed-refs FETCH_HEAD ORIG_HEAD refs/* shallow'"

What made it stop being deterministic here?
And shouldn't we remove the entire objects directory instead of just its children (and same for `refs`)?
Also, what is the reason for removing all these extra dirs/files?
