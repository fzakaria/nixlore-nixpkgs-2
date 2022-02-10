From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Thu, 10 Feb 2022 20:00:42 +0000
Message-ID: <155257.rc804059973@nixpkgs.nixlore.dev>
In-Reply-To: <155257.rc794987359@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev> <155257.rc794987359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r804059973
X-GitHub-Login: IvarWithoutBones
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

Good idea, that could be useful in scenarios where `$out/lib/$pname` is already used as well. I've added the `installPath` flag :+1:
