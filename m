From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Tue, 03 Aug 2021 11:21:17 +0000
Message-ID: <98214.rc681667296@nixpkgs.nixlore.dev>
In-Reply-To: <98214.rc681661156@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev> <98214.rc681661156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#discussion_r681667296
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -13,7 +16,10 @@ let
>  
>      lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { lib = prev; });
>  
> -    agda = withPackages [] // { inherit withPackages; };
> +    agda = withPackages [] // {
> +      inherit withPackages;
> +      passthru.tests.all = withPackages (lib.filter (pkg: agdaPackages.lib.isUnbrokenAgdaPackage pkg) (lib.attrValues agdaPackages));

https://github.com/NixOS/nixpkgs/blob/7c1b01613fd205cdebe459e119b3b702891769c7/pkgs/top-level/agda-packages.nix#L8 here it is
