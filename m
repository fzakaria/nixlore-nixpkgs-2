From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:03:20 +0000
Message-ID: <190129.rc965868097@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965468484@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965468484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965868097
X-GitHub-Login: corngood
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

Submodules have extra remote refs in `refs/` and thus `packed-refs`. `logs/` and `index` have timestamps.  `hooks` I'm not totally sure, about, but it had a bunch of files that aren't needed.  `FETCH_HEAD` is also not needed.

The version of git in nixpkgs requires `objects/` to exist in gitdir in order for it to do what it's needed for in the build, which is mostly just getting `HEAD` and the remote url, I think.

Honestly the way it uses git is pretty crazy.  Long-term I'd like to create a script that can pull out all refs from this repo into nix and fetch them with `fetchgit`.
