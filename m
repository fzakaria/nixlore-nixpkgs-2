From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Mon, 20 Jun 2022 18:32:53 +0000
Message-ID: <173889.rc901928859@nixpkgs.nixlore.dev>
In-Reply-To: <173889.rc900047938@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.rc900047938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r901928859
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

Oh, right, I misunderstood that part.

Still, disabling globalization has some implications for application behaviour (https://github.com/dotnet/runtime/blob/main/docs/design/features/globalization-invariant-mode.md). I'm not sure enabling it globally is a good idea, since it may introduce application bugs specific to NixOS, that may be undetected if the application tests don't cover invariant mode cases.

I'm not sure what a better alternative is. Is there a way to add some sort of warning during the build or a documentation note? That way at least someone packaging a new application will have some information if they run into globalization-specific bugs.
