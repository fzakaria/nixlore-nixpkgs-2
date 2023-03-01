From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 07:47:49 +0000
Message-ID: <217585.rc1121288769@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1121229900@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1121229900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121288769
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16103,7 +16103,10 @@ with pkgs;
>    };
>    swiPrologWithGui = swiProlog.override { withGui = true; };
>  
> -  tbb = callPackage ../development/libraries/tbb { };
> +  tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
> +  tbb_2021_8 = callPackage ../development/libraries/tbb { };
> +  # many packages fail with latest version, so they need to be updated one-by-one
> +  tbb = tbb_2020_3;

About 100 packages build and 100 fail (https://github.com/NixOS/nixpkgs/pull/214762#issuecomment-1418286637). So i thought we could change the working 100 to the new version and leave the other on the old.

You say that will cause unexpected issues? I did not have time to read the post.

So far i understand that when we have 2 libraries, that use the two versions of tbb and one package that use these two libraries, we will have issues. So i would try to update as much as possible and test the program. I guess in case of an issue, they will not even start?

How does this contradict the feature of Nix to be able to have multiple versions of libraries on the same system? Why is it different here than with other dependencies? I guess it would also not be possible to have multiple glibc? I hope such limitations of Nix are documented somewhere.

The whole point of this change (for me) is to be able to use the new version for the [CCTag](https://github.com/alicevision/CCTag) library, that is needed for [Meshroom](https://github.com/NixOS/nixpkgs/pull/216403).
