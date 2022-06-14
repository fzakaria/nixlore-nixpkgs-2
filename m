From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: use SRI hash format, reformat the package, minor buildInputs changes
Date: Tue, 14 Jun 2022 23:18:58 +0000
Message-ID: <177349.rc897395226@nixpkgs.nixlore.dev>
In-Reply-To: <177349.rc896158292@nixpkgs.nixlore.dev>
References: <177349@nixpkgs.nixlore.dev> <177349.rc896158292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177349#discussion_r897395226
X-GitHub-Login: AndersonTorres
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

This is a more typical usage, because it removes the redundancy of `platforms` and `maintainers`.
On the other hand, bringing `lib` into the scope of all expression is discouraged.
