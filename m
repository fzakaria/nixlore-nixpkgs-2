From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 03:14:45 +0000
Message-ID: <217585.rc1121084587@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1113929744@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1113929744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121084587
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16101,7 +16101,8 @@ with pkgs;
>    };
>    swiPrologWithGui = swiProlog.override { withGui = true; };
>  
> -  tbb = callPackage ../development/libraries/tbb { };
> +  inherit (callPackages ../development/libraries/tbb { })
> +    tbb tbb_2020_3 tbb_2021_8;

Updating the default (tbb) to tbb_2021_8 would break half of the packages using it (https://github.com/NixOS/nixpkgs/pull/214762#issuecomment-1418286637), so it is out-of-scope of this PR!

But i will make the latest version default.nix.
