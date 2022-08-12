From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Fri, 12 Aug 2022 18:18:39 +0000
Message-ID: <185327.rc944703651@nixpkgs.nixlore.dev>
In-Reply-To: <185327.patch.a51403e1f583@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev> <185327.patch.a51403e1f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#discussion_r944703651
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -169,107 +170,33 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
>      };
>    };
>  
> -  Boogie_2_4_1 = buildDotnetPackage rec {
> -    pname = "Boogie";
> -    version = "2.4.1";
> +  Dafny =  buildDotnetModule rec {

I would prefer for this to be done in a seperate file instead of `dotnetPackages.nix`, it makes the package easier to discover IMO.


This file is mainly used for legacy `buildDotnetPackage` derivations, because of this I also believe splitting this package away would be best.
