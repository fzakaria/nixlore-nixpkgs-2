From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: use SRI hash format, reformat the package, minor buildInputs changes
Date: Mon, 13 Jun 2022 21:31:10 +0000
Message-ID: <177349.rc896158292@nixpkgs.nixlore.dev>
In-Reply-To: <177349.patch.312928f0bc5d@nixpkgs.nixlore.dev>
References: <177349@nixpkgs.nixlore.dev> <177349.patch.312928f0bc5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177349#discussion_r896158292
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -75,80 +84,89 @@ stdenv.mkDerivation (rec {
> [...]
>    # du: 8.7 M locale + 0.4 M man pages
> -  + optionalString minimal ''
> +  + lib.optionalString minimal ''
>      rm -r "$out/share"
>    '';
>  
> -  meta = {
> +  meta = with lib; {

Why not get rid of that `with` as well? It's the only one left
