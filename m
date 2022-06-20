From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Mon, 20 Jun 2022 17:00:35 +0000
Message-ID: <173889.rc901861984@nixpkgs.nixlore.dev>
In-Reply-To: <173889.rc900047938@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.rc900047938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r901861984
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
> @@ -13,6 +13,11 @@ dotnetConfigureHook() {
>          parallelFlag="--disable-parallel"
>      fi
>  
> +    # Required for cross compiling, but breaks at least one package
> +    if ! [ "${dontDotnetGlobalizationInvariantFlag}" ]; then
> +        dotnetFlags+=("-p:InvariantGlobalization=true")

The flag is used for all packages except the ones enabling this flag though, not sure what a better solution would be.
