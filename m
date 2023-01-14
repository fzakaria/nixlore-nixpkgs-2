From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Sat, 14 Jan 2023 20:38:52 +0000
Message-ID: <194276.rc1070410705@nixpkgs.nixlore.dev>
In-Reply-To: <194276.patch.824d40aa0400@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.patch.824d40aa0400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1070410705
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

Why is this only for selfContainedBuild?
