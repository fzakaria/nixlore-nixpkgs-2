From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 29 Jan 2024 09:34:09 +0000
Message-ID: <190129.rc1469308479@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1468789278@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1468789278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1469308479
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

Oh, that's a good idea actually. I think the Core referred to the .NET Core product, to avoid conflicts with the dotnetPackages namespace.

I think we can leave the dotnet8Packages then. Are the binary 8.0 build also available under this name?

And also I wonder what should we do in case we'll want to have multiple minor versions at once (like 8.0 and 8.1), but I don't think something like that will be needed often.

Overall I agree with you, and the whole dotnet package naming needs a big refactor, unfortunately that will be hard to do without breaking changes :)
