From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Mon, 20 Jun 2022 19:58:19 +0000
Message-ID: <173889.rc901968816@nixpkgs.nixlore.dev>
In-Reply-To: <173889.rc900047938@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.rc900047938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r901968816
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

> Still, disabling globalization has some implications for application behaviour (https://github.com/dotnet/runtime/blob/main/docs/design/features/globalization-invariant-mode.md). I'm not sure enabling it globally is a good idea, since it may introduce application bugs specific to NixOS, that may be undetected if the application tests don't cover invariant mode cases.

That's a good point, I hadn't considered that before. After looking into this further I found that we can just use the `icu` package used in `build-dotnet.nix` and wrap it into `LD_LIBRARY_PATH`, that works on both the natively and cross compiled binaries. With that we don't need this flag anymore, or the environment variables added to the sdk's setup hook :+1:
