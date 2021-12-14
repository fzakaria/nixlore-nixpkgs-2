From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd, game-music-emu: fix aarch64-darwin build
Date: Tue, 14 Dec 2021 02:05:06 +0000
Message-ID: <147646.rc768261431@nixpkgs.nixlore.dev>
In-Reply-To: <147646.patch.c544e709d125@nixpkgs.nixlore.dev>
References: <147646@nixpkgs.nixlore.dev> <147646.patch.c544e709d125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147646#discussion_r768261431
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20971,7 +20971,7 @@ with pkgs;
>    mod_timestamp = apacheHttpdPackages.mod_timestamp;
>  
>    inherit (callPackages ../servers/mpd {
> -    stdenv = if stdenv.cc.isClang then llvmPackages_8.stdenv else stdenv;
> +    stdenv = if (with stdenv; cc.isClang && isx86_64) then llvmPackages_8.stdenv else stdenv;

This line can be dropped completely, since #148396 will upgrade clang to 11 on all darwin platforms.
