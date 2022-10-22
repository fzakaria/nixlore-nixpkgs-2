From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: properly copy license files
Date: Sat, 22 Oct 2022 14:36:10 +0000
Message-ID: <194797.rc1002497333@nixpkgs.nixlore.dev>
In-Reply-To: <194797.patch.2c3a2ac7e2ce@nixpkgs.nixlore.dev>
References: <194797@nixpkgs.nixlore.dev> <194797.patch.2c3a2ac7e2ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194797#discussion_r1002497333
X-GitHub-Login: SuperSandro2000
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

We can't use symlinks here?
