From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: fix darwin build
Date: Fri, 26 Feb 2021 13:55:57 +0000
Message-ID: <112795.rc583654188@nixpkgs.nixlore.dev>
In-Reply-To: <112795.patch.cf089b1ec41d@nixpkgs.nixlore.dev>
References: <112795@nixpkgs.nixlore.dev> <112795.patch.cf089b1ec41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112795#discussion_r583654188
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -194,20 +252,24 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = !stdenv.isDarwin && stdenv.isx86_64;
>  
>    meta = with lib; {
>      homepage = "https://www.sourcetrail.com";
>      description = "A cross-platform source explorer for C/C++ and Java";
>      platforms = platforms.all;
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Plus;

Should the license also be changed in `python.nix`? Please also make a separate commit for license changes in the future.

(I noticed this in my initial review, but then for some reason missed it when I wanted to comment on it.)
