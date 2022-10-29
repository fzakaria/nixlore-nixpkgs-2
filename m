From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: properly copy license files
Date: Sat, 29 Oct 2022 12:40:58 +0000
Message-ID: <194797.rc1008694920@nixpkgs.nixlore.dev>
In-Reply-To: <194797.rc1002497333@nixpkgs.nixlore.dev>
References: <194797@nixpkgs.nixlore.dev> <194797.rc1002497333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194797#discussion_r1008694920
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -21,7 +21,7 @@ assert lib.assertMsg ((builtins.length packages) > 0)
>        makeWrapper
>      ];
>      postBuild = ''
> -      cp -R ${cli}/{dotnet,LICENSE.txt,nix-support,ThirdPartyNotices.txt} $out/
> +      cp -R ${cli}/{dotnet,share,nix-support} $out/

Unfortunately not, since with symlinks the dotnet CLI does not find all specified dotnet versions - only the one the CLI belongs to.
