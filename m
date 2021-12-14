From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd, game-music-emu: fix aarch64-darwin build
Date: Tue, 14 Dec 2021 12:58:15 +0000
Message-ID: <147646.rc768639304@nixpkgs.nixlore.dev>
In-Reply-To: <147646.rc768261431@nixpkgs.nixlore.dev>
References: <147646@nixpkgs.nixlore.dev> <147646.rc768261431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147646#discussion_r768639304
X-GitHub-Login: ylh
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

Sounds good, I'll force push to a more sensible changeset once #148396 gets merged (waiting so as not to trigger an ofborg eval where I know `x86_64-darwin` will fail).
