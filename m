From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 29 Jan 2024 16:45:38 +0000
Message-ID: <190129.rc1469886807@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1468789278@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1468789278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1469886807
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -934,6 +934,8 @@ with pkgs;
>  
>    dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
>  
> +  dotnet8Packages = recurseIntoAttrs (callPackage ../development/compilers/dotnet/sdk/8 {});

I guess we can go with `dotnetPackages_8`. Not a fan of the name, but it solves the ambiguity problem.

I think the .NET 8.0 binary versions should be also available there, ie. `dotnetPackages_8.sdk-bin`. Then, making the switch over should be a little bit easier.
