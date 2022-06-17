From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Fri, 17 Jun 2022 11:55:44 +0000
Message-ID: <173889.rc900047938@nixpkgs.nixlore.dev>
In-Reply-To: <173889.patch.0d8b21b3c840@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.patch.0d8b21b3c840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r900047938
X-GitHub-Login: mdarocha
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

Since its used only on one package, isnt it better to set dotnetFlags there instead of adding another config option to buildDotnetModule?
