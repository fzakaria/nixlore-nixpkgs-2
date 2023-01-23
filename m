From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Mon, 23 Jan 2023 14:00:38 +0000
Message-ID: <194276.rc1084093282@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1070410705@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1070410705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1084093282
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
> @@ -7,17 +7,20 @@ dotnetInstallHook() {
>      runHook preInstall
>  
>      if [ "${selfContainedBuild-}" ]; then
> -        dotnetInstallFlags+=("--self-contained")
> +        dotnetInstallFlags+=(--runtime "@runtimeId@" "--self-contained")

If `--runtime` is omitted in a `--no-self-contained` build, native libraries for all platforms will be installed in `result/lib/<name>/runtimes`. There is actually an example using `--runtime` and `--self-contained false` together [in dotnet documentations](https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-publish#examples).
