From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] casync: fix cross compilation by passing the correct sphinx
Date: Fri, 23 Sep 2022 00:12:50 +0000
Message-ID: <192169.rc978177626@nixpkgs.nixlore.dev>
In-Reply-To: <192169.rc978054590@nixpkgs.nixlore.dev>
References: <192169@nixpkgs.nixlore.dev> <192169.rc978054590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192169#discussion_r978177626
X-GitHub-Login: NickCao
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

The splicing magic fails when parameters are explicitly passed to callPackage, thus it's required to prefix buildPackages to get the right sphinx.
