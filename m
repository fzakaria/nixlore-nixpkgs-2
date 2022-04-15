From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kotatogram-desktop: update tg_owt, fix build on Darwin & screensharing on Wayland
Date: Fri, 15 Apr 2022 20:56:10 +0000
Message-ID: <168746.rc851511605@nixpkgs.nixlore.dev>
In-Reply-To: <168746.patch.7cd379907426@nixpkgs.nixlore.dev>
References: <168746@nixpkgs.nixlore.dev> <168746.patch.7cd379907426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168746#discussion_r851511605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27082,13 +27082,13 @@ with pkgs;
>  
>      # C++20 is required, darwin has Clang 7 by default, aarch64 has gcc 9 by default
>      stdenv = if stdenv.isDarwin
> -      then llvmPackages_12.libcxxStdenv
> +      then clang12Stdenv

That is an alias https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L171=

It should be `llvmPackages_12.stdenv`. Also changing the darwin stdenv should be done with care and not rushed in a seemingly unrelated package.
