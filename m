From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcppt: 3.5.0 -> 4.2.1
Date: Sat, 16 Jul 2022 11:55:38 +0000
Message-ID: <179711.rc922672131@nixpkgs.nixlore.dev>
In-Reply-To: <179711.patch.4e434dc70094@nixpkgs.nixlore.dev>
References: <179711@nixpkgs.nixlore.dev> <179711.patch.4e434dc70094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179711#discussion_r922672131
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6019,7 +6019,9 @@ with pkgs;
>  
>    fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
>  
> -  fcppt = callPackage ../development/libraries/fcppt { };
> +  fcppt = callPackage ../development/libraries/fcppt {
> +    stdenv = if stdenv.targetPlatform.isAarch64 then gcc10Stdenv else stdenv;

I'm not very familiar with c++, but changing the stdenv in a c++ library will make it incompatible with other c++ libraries, right ? So it would be impossible to use fcppt with boost (which is an intented use case as far as I can tell)

I suspect you chose gcc10 because aarch64 is still on gcc 9 which does not support all of c++20 yet, in this case there does not seem to be any good solution (apart from keeping the current version for aarch64).

In the end you are the maintainer so I leave the decision up to you.
