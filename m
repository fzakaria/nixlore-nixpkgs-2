From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alttpr-opentracker: 1.8.2 -> 1.8.5
Date: Sat, 07 Jan 2023 19:36:02 +0000
Message-ID: <209427.rc1064039176@nixpkgs.nixlore.dev>
In-Reply-To: <209427.rc1063985650@nixpkgs.nixlore.dev>
References: <209427@nixpkgs.nixlore.dev> <209427.rc1063985650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209427#discussion_r1064039176
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/opentracker/default.nix b/pkgs/tools/games/opentracker/default.nix
> @@ -1,38 +1,43 @@
> [...]
> +    hash = "sha512-nWkPgVYdnBJibyJRdLPe3O3RioDPbzumSritRejmr4CeiPb7aUTON7HjivcV/GKor1guEYu+TJ+QxYrqO/eppg==";
>    };
>  
> -  dotnet-runtime = dotnetCorePackages.runtime_3_1;
> -  dotnet-sdk = dotnetCorePackages.sdk_3_1;
> +  patches = [./remove-project.patch];
> +
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;

The default is currently .NET 6

https://github.com/NixOS/nixpkgs/blob/690eb0d43e51ec138454c2d6b689d7b697a3399f/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L79-L80

It shouldn't matter, unless the project is using reflection and expecting some specific assembly implementation detail. In which case, they should specify it using `global.json`.
