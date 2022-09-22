From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] casync: fix cross compilation by passing the correct sphinx
Date: Thu, 22 Sep 2022 20:25:16 +0000
Message-ID: <192169.rc978054590@nixpkgs.nixlore.dev>
In-Reply-To: <192169.patch.5c2ab1bfaf0f@nixpkgs.nixlore.dev>
References: <192169@nixpkgs.nixlore.dev> <192169.patch.5c2ab1bfaf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192169#discussion_r978054590
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3247,7 +3247,7 @@ with pkgs;
>    keystone = callPackage ../development/libraries/keystone { };
>  
>    casync = callPackage ../applications/networking/sync/casync {
> -    sphinx = python3Packages.sphinx;
> +    sphinx = buildPackages.python3Packages.sphinx;

sphinx is used in derivation as native build input. To avoid following issue, the recommended way is to use buildPackages:
https://github.com/NixOS/nixpkgs/issues/49526
I did not build or test this packages, but can you explain why you had to change this line?
