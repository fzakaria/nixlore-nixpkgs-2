From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: 3.1.420 -> 3.1.422
Date: Sun, 28 Aug 2022 20:53:15 +0000
Message-ID: <181520.rc956780457@nixpkgs.nixlore.dev>
In-Reply-To: <181520.patch.6e8fbbc91bad@nixpkgs.nixlore.dev>
References: <181520@nixpkgs.nixlore.dev> <181520.patch.6e8fbbc91bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181520#discussion_r956780457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -92,21 +92,28 @@ aspnetcore_packages () {
> [...]
>        "Microsoft.AspNetCore.App.Runtime.win-arm" \
>        "Microsoft.AspNetCore.App.Runtime.win-arm64" \
>        "Microsoft.AspNetCore.App.Runtime.win-x64" \
>        "Microsoft.AspNetCore.App.Runtime.win-x86" \
>      )
>  
> +    # Packages that only apply to .NET 5 and up
> +    if [[ ! ( "$version" =~ ^[1-3]\. ) ]]; then

Can we make this comparison less brittle?
