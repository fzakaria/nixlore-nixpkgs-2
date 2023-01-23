From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Mon, 23 Jan 2023 14:05:26 +0000
Message-ID: <194276.rc1084098570@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1070410705@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1070410705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1084098570
X-GitHub-Login: corngood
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

It's probably safe to set it unconditionally then.  Ideally we'd have a test case for whatever that would break.
