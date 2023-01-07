From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alttpr-opentracker: 1.8.2 -> 1.8.5
Date: Sat, 07 Jan 2023 19:31:14 +0000
Message-ID: <209427.rc1064038759@nixpkgs.nixlore.dev>
In-Reply-To: <209427.rc1063985919@nixpkgs.nixlore.dev>
References: <209427@nixpkgs.nixlore.dev> <209427.rc1063985919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209427#discussion_r1064038759
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/opentracker/default.nix b/pkgs/tools/games/opentracker/default.nix
> @@ -1,38 +1,43 @@
> [...]
> -    sha256 = "0nsmyb1wd86465iri9jxl3jp74gxkscvnmr3687ddbia3dv4fz0z";
> +    rev = "refs/tags/${version}";
> +    hash = "sha512-nWkPgVYdnBJibyJRdLPe3O3RioDPbzumSritRejmr4CeiPb7aUTON7HjivcV/GKor1guEYu+TJ+QxYrqO/eppg==";
>    };
>  
> -  dotnet-runtime = dotnetCorePackages.runtime_3_1;
> -  dotnet-sdk = dotnetCorePackages.sdk_3_1;
> +  patches = [./remove-project.patch];

`dotnet sln remove` doesn't work with project GUIDs, only with file paths. The file path doesn't exist anymore in the repo, so `dotnet sln` can't remove it.
