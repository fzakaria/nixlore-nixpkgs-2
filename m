From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Fri, 25 Aug 2023 00:23:57 +0000
Message-ID: <155257.rc1304992979@nixpkgs.nixlore.dev>
In-Reply-To: <155257.rc794987359@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev> <155257.rc794987359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r1304992979
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/build-dotnet-module/hooks/dotnet-fixup-hook.sh
> @@ -0,0 +1,42 @@
> [...]
> +}
> +
> +dotnetFixupHook() {
> +    echo "Executing dotnetFixupPhase"
> +
> +    if [ ! -z "${executables-}" ]; then
> +        for executable in $executables; do
> +            execPath="$out/lib/${pname}/$executable"

So, um, `installPath` was added as a flag to `buildDotnetModule`, but as I learned today, it doesn't seem to be used anywhere or do anything 😅

I imagine it probably got lost during refactoring, but I've opened #251267 about it
